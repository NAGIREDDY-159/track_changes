-- Prompt user for branches
ACCEPT updatedBranch CHAR PROMPT 'Enter updated branch (new version): '
ACCEPT oldBranch     CHAR PROMPT 'Enter old branch (previous version): '

-- Switch to the updated branch
host git checkout &updatedBranch

-- Ensure old branch is available locally
host git fetch origin
host git checkout &oldBranch
host git checkout &updatedBranch

-- Create reports folder
host mkdir reports 1>NUL 2>NUL

-- List of files changed
host git diff --name-only &oldBranch..&updatedBranch > reports/files_changed_&oldBranch._to_&updatedBranch..txt

-- Compact summary (insertions/deletions per file)
host git diff --stat &oldBranch..&updatedBranch > reports/summary_&oldBranch._to_&updatedBranch..txt

-- Full patch (line-by-line)
host git diff &oldBranch..&updatedBranch > reports/diff_&oldBranch._to_&updatedBranch..patch

-- Commit these reports into updated branch
host git add reports/files_changed_&oldBranch._to_&updatedBranch..txt reports/summary_&oldBranch._to_&updatedBranch..txt reports/diff_&oldBranch._to_&updatedBranch..patch

host git commit -m "Add human-readable diffs: &oldBranch → &updatedBranch" || echo "No changes to commit"
