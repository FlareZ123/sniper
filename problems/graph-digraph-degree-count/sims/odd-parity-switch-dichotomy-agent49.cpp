#include <cstdlib>
#include <array>
#include <iostream>
#include <vector>
using namespace std;

template<int CN, int HN> void run() {
  constexpr int N=CN+HN;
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
  long long eligible=0, internal_only=0, cross_only=0, both=0;
  for(int am=0;am<(1<<(int)c_arcs.size());am++) {
    bool A[CN][CN]={}; int ao[CN]={}, ai[CN]={};
    for(int k=0;k<(int)c_arcs.size();k++) if(am>>k&1) {
      auto [u,v]=c_arcs[k]; A[u][v]=true; ao[u]++; ai[v]++;
    }
    struct Pair { int b,c; };
    vector<Pair> opts[CN];
    for(int i=0;i<CN;i++)
      for(int b=0;b<(1<<HN);b++) if(__builtin_popcount((unsigned)b)<=2-ao[i])
        for(int c=0;c<(1<<HN);c++) if(__builtin_popcount((unsigned)c)<=2-ai[i])
          if(ao[i]+__builtin_popcount((unsigned)b)==ai[i]+__builtin_popcount((unsigned)c)) opts[i].push_back({b,c});
    vector<Pair> chosen(CN);
    auto visit = [&](auto&& self, int i)->void {
      if(i<CN) {
        for(auto p:opts[i]) { chosen[i]=p; self(self,i+1); }
        return;
      }
      int bin[HN]={}, coutdeg[HN]={};
      for(int u=0;u<CN;u++) for(int h=0;h<HN;h++) {
        if(chosen[u].b>>h&1) bin[h]++;
        if(chosen[u].c>>h&1) coutdeg[h]++;
      }
      array<int,HN> target{};
      for(int h=0;h<HN;h++) target[h]=bin[h]-coutdeg[h];
      for(const auto& d:ds) {
        if(d.delta!=target) continue;
        bool E[N][N]={}; int M=0, mC=0;
        for(int u=0;u<CN;u++) for(int v=0;v<CN;v++) if(A[u][v]) { E[u][v]=true; M++; mC++; }
        for(int u=0;u<CN;u++) for(int h=0;h<HN;h++) {
          if(chosen[u].b>>h&1) { E[u][h+CN]=true; M++; }
          if(chosen[u].c>>h&1) { E[h+CN][u]=true; M++; }
        }
        for(int k=0;k<(int)h_arcs.size();k++) if(d.mask>>k&1) {
          auto [u,v]=h_arcs[k]; E[u+CN][v+CN]=true; M++;
        }
        if(M%2 || mC%2==0) continue;
        bool parity=true;
        for(int u=0;u<CN;u++) {
          int b=0; for(int h=0;h<HN;h++) b+=E[u][h+CN]+E[h+CN][u];
          if(b%2) parity=false;
        }
        if(!parity) continue;
        eligible++;
        bool internal=false, cross=false;
        for(int u=0;u<CN;u++) for(int v=0;v<CN;v++) if(E[u][v])
          for(int x=CN;x<N;x++) for(int y=CN;y<N;y++)
            if(E[x][y] && !E[u][y] && !E[x][v]) internal=true;
        for(int u=0;u<CN;u++) for(int x=CN;x<N;x++) if(E[u][x])
          for(int y=CN;y<N;y++) for(int v=0;v<CN;v++)
            if(E[y][v] && u!=v && x!=y && !E[u][v] && !E[y][x]) cross=true;
        if(internal && cross) both++;
        else if(internal) internal_only++;
        else if(cross) cross_only++;
        else {
          cout << "COUNTEREXAMPLE CN="<<CN<<" HN="<<HN<<" M="<<M<<" mC="<<mC<<"\n";
          for(int u=0;u<N;u++) for(int v=0;v<N;v++) if(E[u][v]) cout<<u<<"->"<<v<<" ";
          cout<<"\n";
          exit(0);
        }
      }
    };
    visit(visit,0);
  }
  cout<<"CN="<<CN<<" HN="<<HN<<" eligible="<<eligible
      <<" internal_only="<<internal_only<<" cross_only="<<cross_only
      <<" both="<<both<<" no_neither\n";
}
int main(){ run<3,3>(); run<3,4>(); run<4,2>(); run<4,3>(); run<5,2>(); }
