// Positive cycle-count coverage by rooted triangle-extension chains.
// The cofacial expansion and rotation canonicalization are reused verbatim.
#include <bits/stdc++.h>
#define main existing_enumerator_main
#include "enumerate.cpp"
#undef main
using G=vector<R>;

// Count unoriented simple cycles and, for every vertex, the counts
// classified by the index of its unused incident edge.
vector<array<int,3>> root_counts(const G&g,int &C) {
  int n=g.size(),path[64]; uint64_t adj[64]={0};
  for(int u=0;u<n;u++)for(int v:g[u])adj[u]|=1ull<<v;
  vector<array<int,3>> P(n); C=0;
  auto add=[&](int len) {
    C++;
    for(int i=0;i<len;i++){
      int u=path[i],a=path[(i+len-1)%len],b=path[(i+1)%len];
      P[u][3-pos(g[u],a)-pos(g[u],b)]++;
    }
  };
  auto rec=[&](auto&&self,int s,int first,int u,uint64_t visited,int len)->void {
    path[len-1]=u;
    if(len>=3&&(adj[u]&(1ull<<s))&&first<u)add(len);
    uint64_t left=adj[u]&~visited;
    while(left){int v=__builtin_ctzll(left);left&=left-1;
      self(self,s,first,v,visited|(1ull<<v),len+1);}
  };
  for(int s=0;s<n;s++){
    path[0]=s;
    for(int v:g[s])if(v>s)rec(rec,s,v,v,((1ull<<(s+1))-1)|(1ull<<v),2);
  }
  return P;
}

void check_witness_2012() {
  string code="BCDAEFAFGAHIBIJBKCCLMDMNDNEEOPFPLGKQGRHHSIJSTJTKLURMQVNVOOUPQTVRUS";
  for(char &x:code)x-='A'; G g=decode(code);
  int n=g.size(); assert(n==22);
  for(int i=0;i<n;i++) {
    set<int> s(g[i].begin(),g[i].end());
    assert(s.size()==3&&!s.count(i));
    for(int j:s){assert(j>=0&&j<n); assert(find(g[j].begin(),g[j].end(),i)!=g[j].end());}
  }
  assert(faces(g).size()==n/2+2);
  for(int a=-1;a<n;a++)for(int b=a+1;b<n;b++) {
    vector<int> q;vector<bool> vis(n);
    for(int i=0;i<n;i++)if(i!=a&&i!=b){q.push_back(i);vis[i]=true;break;}
    for(size_t j=0;j<q.size();j++)for(int v:g[q[j]])if(v!=a&&v!=b&&!vis[v]){vis[v]=true;q.push_back(v);}
    assert(q.size()==(size_t)(n-1-(a>=0)));
  }
  int C; root_counts(g,C); assert(C==2012&&full_count(g)==2012);
}

int main(int argc,char**argv){
  assert(argc==4);
  int N=atoi(argv[1]),M=atoi(argv[2]),threads=atoi(argv[3]);
  assert(4<=N&&N<=20&&N%2==0&&1183<=M&&M<=100000000&&threads>=1);
  omp_set_dynamic(0);omp_set_num_threads(threads);
  check_witness_2012();
  G K4={{1,2,3},{0,3,2},{0,1,3},{0,2,1}};
  unordered_set<string> cur{canonical(K4)};
  set<array<int,3>> seeds;
  vector<vector<unsigned char>> seen(threads,vector<unsigned char>(M+1));
  long long states=0;
  // Each state comes from a real rooted cubic graph; its closure
  // has C=2*a+b+d cycles. Both transformations strictly increase C.
  auto f=[&](auto&&self,int a,int b,int d,vector<unsigned char>&v,long long&count)->void{
    int c=2*a+b+d;if(c>M)return;v[c]=1;count++;
    self(self,2*a,b+1,d+b,v,count);
    if(a!=b)self(self,a+b,a+1,d+a,v,count);
  };
  for(int n=4;n<=N;n+=2){
    vector<array<int,3>> add;
    for(auto&s:cur){
      int C=0;auto P=root_counts(decode(s),C);
      if(C<=M)seen[0][C]=1;
      for(auto p:P){
        int d=C-p[0]-p[1]-p[2];assert(d>=0);
        for(int i=0;i<3;i++){
          array<int,3>a={p[(i+1)%3]+p[(i+2)%3],p[i]+1,d+p[i]};
          if(seeds.insert(a).second)add.push_back(a);
        }
      }
    }
#pragma omp parallel for schedule(dynamic,1) reduction(+:states)
    for(size_t i=0;i<add.size();i++){auto a=add[i];f(f,a[0],a[1],a[2],seen[omp_get_thread_num()],states);}
    int miss=0,last=0,mx=0,gap=0;
    for(int c=1183;c<=M;c++){
      bool yes=false;for(auto&v:seen)yes|=v[c];
      if(!yes)miss++,last=c,mx=max(mx,++gap);else gap=0;
    }
    cerr<<"n="<<n<<" graphs="<<cur.size()<<" seeds="<<seeds.size()<<" states="<<states<<" missing="<<miss<<" last="<<last<<" maxgap="<<mx<<"\n";
    if(!miss||n==N)break;
    unordered_set<string> next;
    for(auto&s:cur){
      auto g=decode(s);auto F=faces(g);
      set<pair<pair<int,int>,pair<int,int>>> done;
      for(auto&f:F)for(int j=0;j<(int)f.size();j++)for(int k=j+1;k<(int)f.size();k++){
        auto e=f[j],ff=f[k];pair<int,int>e0=minmax(e.first,e.second),f0=minmax(ff.first,ff.second);
        if(!done.insert(minmax(e0,f0)).second)continue;
        next.insert(canonical(expand(g,e,ff)));
      }
    }
    cur.swap(next);
  }
  ofstream out("chain-missing-"+to_string(N)+"-"+to_string(M)+".txt");assert(out);
  for(int c=1183;c<=M;c++){
    bool yes=false;for(auto&v:seen)yes|=v[c];if(!yes)out<<c<<"\n";
  }
}
