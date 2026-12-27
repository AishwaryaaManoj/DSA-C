#include <stdio.h>
#include <string.h>

#define MAX 100

int dp[MAX + 1][MAX + 1];

int main() {
    char a[MAX + 1], b[MAX + 1], lcs[MAX + 1];
    int i, j, k, m, n, len;

    printf("Enter first string: ");
    scanf("%100s", a);

    printf("Enter second string: ");
    scanf("%100s", b);

    m = strlen(a);
    n = strlen(b);

    for (i = 0; i <= m; i++) {
        for (j = 0; j <= n; j++) {
            if (i == 0 || j == 0)
                dp[i][j] = 0;
            else if (a[i - 1] == b[j - 1])
                dp[i][j] = dp[i - 1][j - 1] + 1;
            else
                dp[i][j] = dp[i - 1][j] > dp[i][j - 1]
                         ? dp[i - 1][j] : dp[i][j - 1];
        }
    }

    len = dp[m][n];
    printf("LCS length: %d\n", len);

    lcs[len] = '\0';
    i = m;
    j = n;
    k = len - 1;

    while (i > 0 && j > 0) {
        if (a[i - 1] == b[j - 1]) {
            lcs[k--] = a[i - 1];
            i--;
            j--;
        }
        else if (dp[i - 1][j] > dp[i][j - 1])
            i--;
        else
            j--;
    }

    printf("LCS string: %s", lcs);

    return 0;
}
