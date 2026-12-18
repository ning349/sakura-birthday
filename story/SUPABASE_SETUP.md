# Publish and configure the shared story page

The page is located at `story/index.html`. It keeps the birthday homepage intact and is designed to be published at:

`https://ning349.github.io/sakura-birthday/story/`

The page is not live until the changes are pushed to GitHub and GitHub Pages is enabled. Its media bucket is public so anyone with the page URL can view uploaded photos, videos, and audio. Only the Supabase account whose user ID is configured below can edit or upload.

## 1. Verify the Supabase project and owner account

The page is configured for the Supabase project and owner UUID supplied by the site owner. In **Authentication → Users**, confirm that UUID belongs to the account you intend to use. Disable public sign-ups in **Authentication → Settings** so visitors cannot create accounts.

Never put a Supabase `service_role` or secret key in this HTML file.

## 2. Create the database and storage policies

1. Open **SQL Editor** in Supabase.
2. Run `supabase-setup.sql` as provided. It already restricts writes to the configured owner UUID. If this page has already been set up, run the updated script again: it adds separate friend/lover content partitions and migrates existing slides into the lover partition. The friend partition starts empty.

The script creates a public-read table and media bucket, and restricts all writes to that UUID. Do not remove those row-level security or storage policies.

## 3. Connect the page

`story/index.html` is already configured with the supplied project URL, publishable key, and owner UUID. If you ever switch projects, update these constants near the start of the script:

- `SUPABASE_URL`: your project URL.
- `SUPABASE_ANON_KEY`: your anon/publishable key.
- `OWNER_USER_ID`: the owner UUID from step 1.

The anon/publishable key is intended for browser use; the RLS policies are what protect writes.

## 4. Publish with GitHub Pages

1. Push the repository changes to GitHub.
2. In the repository, open **Settings → Pages** and publish from the default branch, repository root.
3. Wait for the Pages deployment to finish. The story page will be at `https://ning349.github.io/sakura-birthday/story/`.

The birthday homepage remains at the repository root. Share the `/story/` URL for the shared story.

## Notes

- The page accepts image, video, and audio files up to 50 MB each. Storage quota and bandwidth depend on your Supabase plan.
- The cover photo is uploaded by clicking the photo frame while signed in as the owner. It is stored in the same public bucket and is visible to all visitors.
- Files over 6 MB use resumable uploads; Supabase Storage's global file size limit and this bucket's 50 MB limit both apply. In **Storage → Settings**, keep the global limit at 50 MB or higher (Free plans are capped at 50 MB).
- Uploaded media is publicly readable by design. Do not upload anything you do not want anyone with the URL to see.
- Visitors can view and export the selected friend or lover content without signing in; only the owner can upload, edit captions, replace, or delete media. Each partition has its own captions and media.
