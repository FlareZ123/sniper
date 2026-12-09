#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;

// Exact selected-pair queries in the same fully enumerated Gallai graphs
// used by rainbow-diameter.cpp.  No diameter search or orbit census is run.
int main() {
  unsigned total = 0;
  for (int s = 1; s <= 4; ++s) {
    const int n = s+1, k = 4, m = n*(n-1)/2;
    vector<pair<int,int>> edges;
    int eid[6][6]{};
    for (int i=0; i<n; ++i) for (int j=i+1; j<n; ++j) {
      eid[i][j]=eid[j][i]=edges.size(); edges.push_back({i,j});
    }
    vector<uint32_t> powk(m+1,1);
    for (int i=1; i<=m; ++i) powk[i]=4*powk[i-1];
    vector<vector<array<int,2>>> triangles(m);
    for (int e=0; e<m; ++e) {
      auto [u,v]=edges[e];
      for (int w=0; w<n; ++w) if (w!=u && w!=v)
        triangles[e].push_back({eid[u][w],eid[v][w]});
    }
    vector<uint32_t> states;
    vector<int32_t> index(powk[m],-1);
    vector<int> assigned(m,0);
    auto enumerate = [&](auto&& self,int e,uint32_t code)->void {
      if (e==m) {index[code]=states.size(); states.push_back(code); return;}
      for (int c=0; c<k; ++c) {
        bool ok=true;
        for (auto t:triangles[e])
          if (t[0]<e && t[1]<e && assigned[t[0]]!=assigned[t[1]] &&
              c!=assigned[t[0]] && c!=assigned[t[1]]) {ok=false; break;}
        if (ok) {assigned[e]=c; self(self,e+1,code+c*powk[e]);}
      }
    };
    enumerate(enumerate,0,0);
    vector<uint32_t> offsets(states.size()+1), adj;
    for (size_t p=0; p<states.size(); ++p) {
      uint32_t z=states[p]; vector<int> c(m);
      for (int e=0; e<m; ++e) {c[e]=z%4; z/=4;}
      for (int e=0; e<m; ++e) for (int b=0; b<4; ++b) if (b!=c[e]) {
        bool ok=true;
        for (auto t:triangles[e]) if (c[t[0]]!=c[t[1]] &&
             b!=c[t[0]] && b!=c[t[1]]) {ok=false; break;}
        if (ok) {
          uint32_t next=states[p]+int64_t(b-c[e])*powk[e];
          assert(index[next]>=0); adj.push_back(index[next]);
        }
      }
      offsets[p+1]=adj.size();
    }
    const int bits=s*(s-1)/2;
    map<pair<int,int>,int> counts;
    for (int mask=0; mask<(1<<bits); ++mask) {
      uint32_t source=0, target=0;
      int interior[5][5]{};
      for (int j=1; j<n; ++j) {
        source+=2*powk[eid[0][j]]; target+=3*powk[eid[0][j]];
      }
      int ebit=0;
      for (int i=1; i<n; ++i) for (int j=i+1; j<n; ++j) {
        int c=(mask>>ebit++)&1; interior[i-1][j-1]=interior[j-1][i-1]=c;
        source+=c*powk[eid[i][j]]; target+=c*powk[eid[i][j]];
      }
      vector<int> dp(1<<s,1000000); dp[0]=0;
      for (int S=1; S<(1<<s); ++S) for (int v=0; v<s; ++v) if (S>>v&1) {
        int zeros=0,ones=0;
        for (int w=0; w<s; ++w) if (w!=v && (S>>w&1))
          (interior[v][w]?ones:zeros)++;
        dp[S]=min(dp[S],dp[S^(1<<v)]+min(zeros,ones));
      }
      vector<int> dist(states.size(),-1);
      vector<uint32_t> queue(states.size());
      const auto si=index[source], ti=index[target];
      assert(si>=0 && ti>=0);
      size_t left=0,right=1; queue[0]=si; dist[si]=0;
      while (left<right && dist[ti]<0) {
        auto u=queue[left++];
        for (uint32_t p=offsets[u]; p<offsets[u+1]; ++p) {
          auto v=adj[p];
          if (dist[v]<0) {dist[v]=dist[u]+1; queue[right++]=v;}
        }
      }
      const int te=dp.back(), expected=2*s-1+2*te;
      if (dist[ti]!=expected) {
        cerr<<"FAIL s="<<s<<" mask="<<mask<<" te="<<te
            <<" distance="<<dist[ti]<<" expected="<<expected<<"\n";
        return 1;
      }
      counts[{te,dist[ti]}]++; total++;
    }
    cout<<"interior_order "<<s<<" palette 4 states "<<states.size()
        <<" directed_moves "<<adj.size()<<" binary_interiors "<<(1<<bits)<<"\n";
    for (auto [key,count]:counts)
      cout<<"  threshold_edits "<<key.first<<" exact_distance "<<key.second
          <<" labelled_interiors "<<count<<"\n";
  }
  cout<<"PASS: "<<total<<" exact selected-pair BFS distances agree with 2s-1+2te(G)\n";
}
