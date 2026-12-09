#include <array>
#include <iostream>
#include <vector>
using namespace std;

// Exhaust all balanced digraphs with C={0,1,2}, d_C<=2 and H of size HN.
template<int HN> void run() {
  constexpr int CN=3, N=CN+HN;
  vector<pair<int,int>> c_arcs, h_arcs;
  for(int i=0;i<CN;i++) for(int j=0;j<CN;j++) if(i!=j) c_arcs.push_back({i,j});
  for(int i=0;i<HN;i++) for(int j=0;j<HN;j++) if(i!=j) h_arcs.push_back({i,j});
  struct DInfo { int mask; array<int,HN> delta{}; };
  vector<DInfo> ds;
  for(int mask=0;mask<(1<<(int)h_arcs.size());mask++) {
    DInfo d; d.mask=mask; int out[HN]={}, in[HN]={};
    for(int k=0;k<(int)h_arcs.size();k++) if(mask>>k&1) {
      auto [u,v]=h_arcs[k]; out[u]++; in[v]++;
    }
    for(int i=0;i<HN;i++) d.delta[i]=out[i]-in[i];
    ds.push_back(d);
  }
  long long eligible=0;
  for(int am=0;am<64;am++) {
    bool A[CN][CN]={}; int ao[CN]={}, ai[CN]={};
    for(int k=0;k<6;k++) if(am>>k&1) {
      auto [u,v]=c_arcs[k]; A[u][v]=true; ao[u]++; ai[v]++;
    }
    struct Pair { int b,c; };
    vector<Pair> opts[CN];
    for(int i=0;i<CN;i++)
      for(int b=0;b<(1<<HN);b++) if(__builtin_popcount((unsigned)b)<=2-ao[i])
        for(int c=0;c<(1<<HN);c++) if(__builtin_popcount((unsigned)c)<=2-ai[i])
          if(ao[i]+__builtin_popcount((unsigned)b)==ai[i]+__builtin_popcount((unsigned)c)) opts[i].push_back({b,c});
    for(auto p0:opts[0]) for(auto p1:opts[1]) for(auto p2:opts[2]) {
      Pair ps[3]={p0,p1,p2}; int bin[HN]={}, coutdeg[HN]={};
      for(int i=0;i<CN;i++) for(int h=0;h<HN;h++) {
        if(ps[i].b>>h&1) bin[h]++;
        if(ps[i].c>>h&1) coutdeg[h]++;
      }
      array<int,HN> target{};
      for(int h=0;h<HN;h++) target[h]=bin[h]-coutdeg[h];
      for(const auto &d:ds) {
        if(d.delta!=target) continue;
        bool E[N][N]={}; int M=0, mC=0;
        for(int i=0;i<CN;i++) for(int j=0;j<CN;j++) if(A[i][j]) { E[i][j]=true; M++; mC++; }
        for(int i=0;i<CN;i++) for(int h=0;h<HN;h++) {
          if(ps[i].b>>h&1) { E[i][h+CN]=true; M++; }
          if(ps[i].c>>h&1) { E[h+CN][i]=true; M++; }
        }
        for(int k=0;k<(int)h_arcs.size();k++) if(d.mask>>k&1) {
          auto [u,v]=h_arcs[k]; E[u+CN][v+CN]=true; M++;
        }
        if(M%2==1 || mC%2==0) continue;
        bool parity=true;
        for(int i=0;i<CN;i++) {
          int b=0; for(int h=0;h<HN;h++) b+=E[i][h+CN]+E[h+CN][i];
          if(b%2) parity=false;
        }
        if(!parity) continue;
        eligible++;
        bool sw=false;
        for(int u=0;u<CN;u++) for(int v=0;v<CN;v++) if(E[u][v])
          for(int x=CN;x<N;x++) for(int y=CN;y<N;y++)
            if(E[x][y] && !E[u][y] && !E[x][v]) sw=true;
        if(!sw) {
          cout << "COUNTEREXAMPLE HN=" << HN << " M=" << M << " mC=" << mC << "\n";
          for(int i=0;i<N;i++) for(int j=0;j<N;j++) if(E[i][j]) cout << i << "->" << j << " ";
          cout << "\n"; return;
        }
      }
    }
  }
  cout << "HN=" << HN << " eligible=" << eligible << " no_counterexample\n";
}
int main() { run<3>(); run<4>(); }
