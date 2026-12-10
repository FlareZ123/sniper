// Deterministic DSATUR obstruction checker for the order-19 h=(0,2^6) profiles.
// Input: one seven-by-seven mixed-row profile (49 integers) per record.
// Output: EX when a proper colouring of an induced compatibility graph
// uses fewer than the forced number k_z of vertices; otherwise UNRESOLVED.
// This checker uses only necessary conditions, so every EX is a sound exclusion.

#include <bits/stdc++.h>
using namespace std;

constexpr int m=7, n=19, a=12, R=9;
using H=array<uint8_t,m>;
using G=array<H,m>;
using U=uint64_t;
using Bits=vector<U>;

vector<H> allHist;
vector<H> V;
vector<Bits> adj, pos;
int N=0, W=0;

void gen(int z,int rem,H& h) {
  if(z==m-1) { h[z]=rem; allHist.push_back(h); return; }
  for(int x=0;x<=rem;x++) { h[z]=x; gen(z+1,rem-x,h); }
}
int overlap(const H& x,const H& y) {
  int s=0; for(int z=0;z<m;z++) s+=min(int(x[z]),int(y[z])); return s;
}
void setbit(Bits& b,int i) { b[i/64]|=1ULL<<(i%64); }
void delbit(Bits& b,int i) { b[i/64]&=~(1ULL<<(i%64)); }
int firstbit(const Bits& b) {
  for(int w=0;w<W;w++) if(b[w]) return w*64+__builtin_ctzll(b[w]);
  return -1;
}
int pop(const Bits& b) {
  int s=0; for(U x:b) s+=__builtin_popcountll(x); return s;
}
Bits inter(const Bits& x,const Bits& y) {
  Bits q(W); for(int w=0;w<W;w++) q[w]=x[w]&y[w]; return q;
}

// A deterministic DSATUR greedy colouring. Any returned colouring is proper;
// optimality is neither claimed nor needed for the clique obstruction.
int dsatur(const Bits& P,vector<int>& assignment,int tieMode) {
  vector<int> verts;
  for(int v=0;v<N;v++) if((P[v/64]>>(v%64))&1ULL) verts.push_back(v);
  vector<int> col(N,-1), degree(N,0);
  vector<uint64_t> saturation(N,0);
  for(int v:verts) degree[v]=pop(inter(P,adj[v]));
  int maxColour=-1;
  for(int step=0;step<(int)verts.size();step++) {
    int best=-1, bestSat=-1;
    int bestDegree=(tieMode&1)?INT_MAX:-1;
    for(int v:verts) if(col[v]<0) {
      int sat=__builtin_popcountll(saturation[v]);
      bool better=sat>bestSat;
      if(sat==bestSat) {
        if(tieMode&1) better=degree[v]<bestDegree;
        else better=degree[v]>bestDegree;
        if(degree[v]==bestDegree)
          better=(tieMode&2)?v>best:v<best;
      }
      if(better) { best=v; bestSat=sat; bestDegree=degree[v]; }
    }
    if(best<0) return 64;
    uint64_t used=saturation[best];
    int colour=0;
    while(colour<63 && ((used>>colour)&1ULL)) colour++;
    if(colour>=63) return 64;
    col[best]=colour;
    maxColour=max(maxColour,colour);
    Bits q=inter(P,adj[best]);
    for(int u=firstbit(q);u>=0;u=firstbit(q)) {
      delbit(q,u);
      if(col[u]<0) saturation[u]|=1ULL<<colour;
    }
  }
  assignment=move(col);
  return maxColour+1;
}

uint64_t colouringHash(const vector<int>& colour,const Bits& P) {
  uint64_t h=14695981039346656037ULL;
  for(int v=0;v<N;v++) if((P[v/64]>>(v%64))&1ULL) {
    for(int z=0;z<m;z++) { h^=V[v][z]; h*=1099511628211ULL; }
    h^=uint64_t(colour[v]); h*=1099511628211ULL;
  }
  return h;
}
bool verifyColouring(const vector<int>& colour,const Bits& P) {
  for(int v=0;v<N;v++) if((P[v/64]>>(v%64))&1ULL) {
    Bits q=inter(P,adj[v]);
    for(int u=firstbit(q);u>=0;u=firstbit(q)) {
      delbit(q,u);
      if(u>v && colour[u]==colour[v]) return false;
    }
  }
  return true;
}

bool testProfile(const G& g,int index) {
  array<int,m> cap{},required{},masks{};
  array<H,m> B=g;
  cap.fill(a);
  for(int b=0;b<m;b++) {
    B[b][0]+=m;
    for(int z=0;z<m;z++) if(g[b][z]) {
      cap[z]++;
      required[z]=max(required[z],int(g[b][z]));
      masks[b]|=1<<z;
    }
  }
  vector<pair<int,int>> cuts;
  for(int U=1;U<(1<<m)-1;U++) {
    int K=0,un=0;
    for(int b=0;b<m;b++) if(!(masks[b]&~U)) { K++; un|=masks[b]; }
    if(K && un==U) cuts.push_back({U,K});
  }

  V.clear();
  for(const H& h:allHist) {
    bool ok=true;
    for(int z=0;z<m;z++)
      if(h[z]>cap[z] || (required[z]==a && h[z]==0)) { ok=false; break; }
    if(!ok) continue;
    for(int b=0;b<m;b++) {
      int o=overlap(h,B[b]);
      if(o<1 || o>R) { ok=false; break; }
    }
    if(!ok) continue;
    for(auto [U,k]:cuts) {
      int s=0; for(int z=0;z<m;z++) if((U>>z)&1) s+=h[z];
      if(s<k) { ok=false; break; }
    }
    if(ok) V.push_back(h);
  }

  N=(int)V.size();
  if(N<a) { cerr<<index<<" EX empty-domain N="<<N<<"\n"; return true; }
  W=(N+63)/64;
  adj.assign(N,Bits(W));
  for(int i=0;i<N;i++) for(int j=0;j<i;j++) {
    int o=overlap(V[i],V[j]);
    if(o>=1 && o<=R) { setbit(adj[i],j); setbit(adj[j],i); }
  }
  pos.assign(m,Bits(W));
  for(int i=0;i<N;i++) for(int z=0;z<m;z++) if(V[i][z]) setbit(pos[z],i);

  vector<int> order;
  for(int z=0;z<m;z++) if(required[z]>=10 && required[z]<12) order.push_back(z);
  stable_sort(order.begin(),order.end(),[&](int x,int y){return required[x]>required[y];});
  for(int z:order) {
    const Bits& P=pos[z];
    int k=required[z], best=64, bestMode=-1;
    vector<int> bestColour;
    for(int mode=0;mode<4;mode++) {
      vector<int> colour;
      int c=dsatur(P,colour,mode);
      if(c<best) { best=c; bestMode=mode; bestColour=move(colour); }
      if(c<k) break;
    }
    if(best<k) {
      if(!verifyColouring(bestColour,P)) {
        cerr<<"INTERNAL COLOURING VERIFICATION FAILED profile="<<index<<"\n";
        return false;
      }
      uint64_t hash=colouringHash(bestColour,P);
      cout<<index<<" EX z="<<z<<" k="<<k<<" N="<<N
          <<" P="<<pop(P)<<" colours="<<best<<" mode="<<bestMode
          <<" hash="<<hex<<hash<<dec<<"\n";
      if(dumpCert) {
        cout<<"CERT "<<index<<" "<<z<<" "<<k<<" "<<N<<" "<<pop(P)<<" "<<best
            <<" "<<hex<<hash<<dec;
        for(int v=0;v<N;v++) if((P[v/64]>>(v%64))&1ULL) cout<<" "<<bestColour[v];
        cout<<"\n";
      }
      return true;
    }
  }
  cout<<index<<" UNRESOLVED N="<<N<<" req=";
  for(int z=0;z<m;z++) cout<<required[z]<<',';
  cout<<"\n";
  return false;
}

int main() {
  H h{}; gen(0,n,h);
  cerr<<"histograms="<<allHist.size()<<"\n";
  G g; int x,index=0,excluded=0,unresolved=0;
  while(cin>>x) {
    if(x<0 || x>n) { cerr<<"bad input value\n"; return 2; }
    g[0][0]=x;
    for(int b=0;b<m;b++) for(int z=(b==0);z<m;z++) {
      if(!(cin>>x) || x<0 || x>n) { cerr<<"incomplete profile\n"; return 2; }
      g[b][z]=x;
    }
    if(testProfile(g,index++)) excluded++; else unresolved++;
  }
  cerr<<"FINAL total="<<index<<" excluded="<<excluded<<" unresolved="<<unresolved<<"\n";
  return unresolved?1:0;
}
