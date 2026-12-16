// Exact exhaustive census of ordered simple-undirected (B,C) graph pairs
// for which ordinary integer B*C is a tournament. n=8 bounded ranges.
// GF(2) Gaussian elimination enumerates all necessary C candidates for each B;
// every candidate is then tested with exact integer arithmetic.
// Also checks whether either factor has an efficient open dominating set.
#include <bits/stdc++.h>
using namespace std;

int main(int argc, char **argv) {
  int n = 8;
  int N = n * (n-1) / 2, maxB = 1 << N;
  int start = argc > 1 ? atoi(argv[1]) : 0;
  int end = argc > 2 ? atoi(argv[2]) : maxB;
  if (start < 0 || end > maxB || start >= end) { cerr << "Invalid B range\n"; return 2; }
  vector<pair<int,int>> E;
  int idx[8][8]; memset(idx,-1,sizeof(idx));
  for (int i=0;i<n;i++) for (int j=i+1;j<n;j++) {
    idx[i][j]=idx[j][i]=E.size(); E.push_back({i,j});
  }
  long long modsol=0, tested=0, valid=0, dominating=0;
  int maxFree=0;
  for (int b=start;b<end;b++) {
    int available=((1<<N)-1)^b, varmask[32]={0}, vars=0;
    for (int e=0;e<N;e++) if (available>>e&1) varmask[e]=1<<vars++;
    int rows[32]={0};
    for (int e=0;e<N;e++) {
      auto [i,j]=E[e]; int row=0;
      for (int k=0;k<n;k++) {
        if (k==i||k==j) continue;
        int ik=idx[i][k], jk=idx[j][k];
        if (b>>ik&1) row^=varmask[jk];
        if (b>>jk&1) row^=varmask[ik];
      }
      rows[e]=row|(1<<vars);
    }
    int piv[32]; fill(piv,piv+32,-1); int rank=0;
    for (int col=0;col<vars;col++) {
      int t=rank;
      while (t<N && !(rows[t]>>col&1)) t++;
      if (t==N) continue;
      swap(rows[rank],rows[t]); piv[rank]=col;
      for (int i=0;i<N;i++) if (i!=rank && (rows[i]>>col&1)) rows[i]^=rows[rank];
      rank++;
    }
    bool consistent=true;
    for (int i=rank;i<N;i++) if (rows[i]>>vars&1) consistent=false;
    if (!consistent) continue;
    modsol++;
    int freeN=vars-rank; maxFree=max(maxFree,freeN);
    int sol=0;
    for (int i=0;i<rank;i++) if (rows[i]>>vars&1) sol|=1<<piv[i];
    int basis[32],count=0;
    for (int j=0;j<vars;j++) {
      bool pivot=false;
      for (int i=0;i<rank;i++) if (piv[i]==j) pivot=true;
      if (!pivot) {
        int vec=1<<j;
        for (int i=0;i<rank;i++) if (rows[i]>>j&1) vec|=1<<piv[i];
        basis[count++]=vec;
      }
    }
    for (int mask=0;mask<(1<<freeN);mask++) {
      int cvars=sol;
      for (int j=0;j<freeN;j++) if (mask>>j&1) cvars^=basis[j];
      int c=0;
      for (int e=0;e<N;e++) if (available>>e&1) {
        int pos=__builtin_popcount((unsigned)(available&((1<<e)-1)));
        if (cvars>>pos&1) c|=1<<e;
      }
      bool good=true;
      for (int i=0;i<n&&good;i++) for (int j=i+1;j<n;j++) {
        int val=0;
        for (int k=0;k<n;k++) if (k!=i&&k!=j) {
          val+=((b>>idx[i][k])&1)*((c>>idx[k][j])&1);
          val+=((b>>idx[j][k])&1)*((c>>idx[k][i])&1);
        }
        if (val!=1) {good=false;break;}
      }
      tested++;
      if (!good) continue;
      valid++;
      auto hasOpenPerfectDomination=[&](int G) {
        for (int S=1;S<(1<<n);S++) {
          bool ok=true;
          for (int u=0;u<n;u++) {
            int cnt=0;
            for (int v=0;v<n;v++) if (v!=u && (S>>v&1) &&
                (G>>idx[min(u,v)][max(u,v)]&1)) cnt++;
            if (cnt!=1) {ok=false;break;}
          }
          if (ok) return true;
        }
        return false;
      };
      if (hasOpenPerfectDomination(b)||hasOpenPerfectDomination(c))
        dominating++;
    }
  }
  cout << "n="<<n<<" range="<<start<<".."<<end<<" B="<<maxB<<" mod2-consistent-B="<<modsol
       <<" max-free-bits="<<maxFree<<" integer-candidates="<<tested
       <<" exact-ordered-pairs="<<valid
       <<" factor-with-open-perfect-dominating-set="<<dominating<<"\n";
  if (valid!=0) return 1;
}
