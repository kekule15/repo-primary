
# --- Configuration ---
# List of all remotes you want to push to
REMOTES=("origin" "secondary")
# --- End Configuration ---

# Check if a commit message was provided
if [ -z "$1" ]; then
  echo "Usage: ./push_all.sh <commit_message>"
  exit 1
fi

# 1. Add all changes
echo "Staging all changes..."
git add .

# 2. Commit the changes
echo "Committing changes with message: \"$1\""
git commit -m "$1"

# 3. Push to all defined remotes
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)

echo -e "\n--- Starting Multi-Push to ${REMOTES[@]} on branch $CURRENT_BRANCH ---"

for REMOTE in "${REMOTES[@]}"; do
  echo -e "\n--> Pushing to **$REMOTE**..."
  # Push the current branch to the specified remote
  git push "$REMOTE" "$CURRENT_BRANCH"

  # Check if the push was successful
  if [ $? -ne 0 ]; then
    echo "!!! Failed to push to $REMOTE. Stopping script. !!!"
    exit 1
  fi
done

echo -e "\n✅ Successfully pushed to all repositories!"