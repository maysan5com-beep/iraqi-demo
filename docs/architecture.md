# Architecture notes

## Trust boundaries
- Flutter client is untrusted.
- Firebase Authentication proves account identity, not authorization to every resource.
- Firestore and Storage rules enforce access at the data layer.
- Cloud Run must verify Firebase ID tokens and authorize every protected action.
- Admin privileges must be custom claims assigned only by trusted administrative tooling.

## Messaging privacy
The initial implementation targets member-only chat access and secure transport/storage.
It is not end-to-end encrypted. E2EE requires a separate audited protocol design, key
management, device identity, backup/recovery decisions, and careful multi-device handling.

## Reels pipeline
1. Client requests a short-lived upload authorization from backend.
2. Client uploads directly to object storage using resumable upload.
3. Backend validates object ownership, size, media type and duration.
4. Processing worker transcodes video and creates thumbnail.
5. Moderation status is applied before public distribution.
6. Metadata is written to Firestore; video is delivered through CDN/HLS as scale requires.

## Cost controls
- Default Cloud Run min instances = 0.
- Set max instances and concurrency deliberately.
- Set budget alerts; alerts do not automatically cap all spending.
- Use upload quotas, max video size and retention policies.
- Avoid real-time listeners on large collections.
- Paginate feeds and chat history.
- Use thumbnail previews and adaptive streaming.
