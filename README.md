# apostol_mobprog

## Lab Activity 1A Discussion:
I added an optional hasImagevalue to NewsfeedCard to control whether a post displays an image. When I set hasImage to true, the card displays assets/images/tony.jpg. When I leave it out, the card displays no image. In NewsfeedScreen, I set hasImage: true on posts that have an image. I also listed the image folder in pubspec.yaml so Flutter can load the asset.

## Lab Activity 2A Discussion:
I managed posts and notifications by separating the interface into reusable widgets. The newsfeed card displays each post, while the notification widget handles notification details. This keeps the code organized and makes each part easier to update.

For the enhancement, I focused on making these features clearer and easier to use. One challenge was keeping the layout consistent across different posts and notifications. I addressed this by reusing widgets and applying the same styling patterns. This reduced repeated code and made changes easier to manage.

## Lab Activity 3A: Layout Widgets
I connected the newsfeed, notifications, and profile screens using a PageView and bottom navigation bar. The profile screen has tabs for posts, about, and photos. I reused the PostCard widget for profile posts and used CustomInfo for notifications. For images, the widgets can use asset or network images and show a fallback when no image is provided. The photos tab uses a GridView to display images.	