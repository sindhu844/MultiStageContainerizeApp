# Multi-Stage Dockerfile

## What is a Multi-Stage Dockerfile?

A multi-stage Dockerfile allows us to use multiple `FROM` instructions in a single Dockerfile.

Each `FROM` instruction starts a new build stage. We can use different base images and perform different tasks in each stage.

## Why Do We Use Multi-Stage Dockerfiles?

For applications like React, we need Node.js, npm, dependencies, and build tools to build the application.

However, these tools are not required to serve the final production application.

Carrying all these dependencies and development tools into the final Docker image increases its size unnecessarily.

To avoid this, we use multi-stage builds to create a smaller and more efficient final Docker image.

## How Does It Work?

We divide the Dockerfile into two stages:

### Stage 1: Build Stage

- Use a Node.js base image.
- Install npm dependencies.
- Copy the application source code.
- Build the React application using `npm run build`.
- Generate production-ready static files inside the `build` folder.

### Stage 2: Production Stage

- Use an Nginx web server as the base image.
- Copy only the generated production files from Stage 1.
- Serve the React application using Nginx.

We don't need to carry Node.js, npm, `node_modules`, or development tools into the final image.

## Application Output

The React application running successfully inside a Docker container using Nginx.

![React Application Output](screenshots/multistagecontainerapp_ss.png)

## Image and Container Output
![React Application Output](screenshots/multistagecontainer_image_ss.png)
![React Application Output](screenshots/multistagecontainer_container_ss.png)

## Benefits of Multi-Stage Builds

- Reduces the final Docker image size.
- Keeps unnecessary build tools and dependencies out of the production image.
- Improves deployment efficiency.
- Helps create cleaner production images.
- Separates the application build environment from the production runtime environment.

**Key Takeaway:** Multi-stage builds allow us to use all the tools required to build an application without including all those tools in the final production image.