// Exact signed singleton orbit counts (small n) and sufficient-hole scan.
// g++ -O3 -std=c++17 singleton_transition_parity_agent43.cpp -o check
// ./check count 9 ; ./check scan 11
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Comp {
  vector<vector<int>> cycles; vector<int> d; vector<pair<int,int>> ends;
  vector<int> c,p;
};
Comp make_comp(const vector<int>& b){
  int n=b.size(),m=n-1;
  vector<int>s(2*m),d(2*m),c(2*m,-1),p(2*m);
  auto red=[](int x){return x-1;};
  auto blue=[&](int x){return m+x-1;};
  auto link=[&](int a,int b){s[a]=b;s[b]=a;};
  for(int i=1;i<=m;i+=2){
    link(red(i),red(i+1));link(blue(b[i]),blue(b[i+1]));
  }
  vector<pair<int,int>> ends;
  for(int i=2;i<m;i+=2)ends.push_back({red(i),red(i+1)});
  ends.push_back({red(1),red(m)});
  for(int i=2;i<m;i+=2)ends.push_back({blue(b[i]),blue(b[i+1])});
  ends.push_back({blue(b[1]),blue(b[m])});
  for(int i=0;i<m;i++){auto[a,z]=ends[i];d[a]=d[z]=i;}
  vector<vector<int>>cycles;
  for(int i=0;i<2*m;i++)if(c[i]<0){
    int k=cycles.size(),x=i;vector<int>v;
    while(c[x]<0){
      c[x]=k;p[x]=v.size();v.push_back(x);x=s[x];
      c[x]=k;p[x]=v.size();v.push_back(x);x=(x+m)%(2*m);
    }
    cycles.push_back(v);
  }
  return {cycles,d,ends,c,p};
}
int det(int a,int b){return a&&b&&a!=b;}
U count_orbits(const Comp& g){
  int m=g.ends.size(),k=g.cycles.size(),nv=2*(k-1);
  vector<int>s(m),pre(2*m);U cnt=0,all=1;
  for(int i=0;i<m;i++)all*=3;
  for(U mask=0;mask<all;mask++){
    U t=mask;
    for(int i=0;i<m;i++){s[i]=t%3+1;t/=3;}
    bool ok=true;
    for(auto&c:g.cycles){
      int x=0;for(int v:c){pre[v]=x;x^=s[g.d[v]];}
      if(x){ok=false;break;}
    }
    if(!ok)continue;
    U basis[64]={};int rank=0;
    for(int i=0;i<m;i++){
      auto[a,b]=g.ends[i];
      int rhs=det(s[i],pre[a]^pre[b])^(i==m/2-1||i==m-1);
      U row=U(rhs)<<nv;
      for(int v:{a,b})if(g.c[v]>0){
        int j=2*(g.c[v]-1);
        if(det(s[i],1))row^=1ULL<<j;
        if(det(s[i],2))row^=1ULL<<(j+1);
      }
      while(row){
        int j=__builtin_ctzll(row);
        if(j==nv){ok=false;break;}
        if(!basis[j]){basis[j]=row;rank++;break;}
        row^=basis[j];
      }
      if(!ok)break;
    }
    if(ok)cnt+=1ULL<<(nv-rank);
  }
  if(cnt%6)throw runtime_error("orbit divisibility");
  return cnt/6;
}
bool criterion(const Comp&g){
  int m=g.ends.size(),k=g.cycles.size();
  auto[a,b]=g.ends[m/2-1];auto[c,d]=g.ends[m-1];
  if(k==2)return g.c[a]!=g.c[b]&&g.c[c]!=g.c[d];
  if(k!=1)return false;
  int l=min(g.p[a],g.p[b]),h=max(g.p[a],g.p[b]);
  return (l<g.p[c]&&g.p[c]<h)^(l<g.p[d]&&g.p[d]<h);
}
bool interval(const vector<int>& b){
  int n=b.size();vector<int>pos(n);
  for(int i=0;i<n;i++)pos[b[i]]=i;
  for(int i=0;i<n;i++){
    U seen=0;
    for(int len=1;len<=n-2;len++){
      seen|=1ULL<<pos[(i+len-1)%n];
      if(len>=2){
        U next=((seen<<1)|(seen>>(n-1)))&((1ULL<<n)-1);
        if(__builtin_popcountll(seen&~next)==1)return true;
      }
    }
  }
  return false;
}
int main(int argc,char**argv){
  if(argc!=3)return 2;
  string mode=argv[1];int n=atoi(argv[2]);
  if(n<3||n%2==0||n>11||(mode=="count"&&n>9)||
     (mode!="count"&&mode!="scan"))return 2;
  vector<int>b(n),pos(n),rot(n);iota(b.begin(),b.end(),0);
  U total=0,yes=0,badirr=0;
  do{
    if(b[1]>b.back())continue;
    total++;
    if(mode=="count"){
      auto g=make_comp(b);U c=count_orbits(g);
      if(bool(c%2)!=criterion(g)){cerr<<"FAIL\n";return 1;}
      yes+=bool(c%2);
    }else{
      for(int i=0;i<n;i++)pos[b[i]]=i;
      bool ok=false;
      for(int h=0;h<n&&!ok;h++){
        for(int i=0;i<n;i++)rot[i]=(b[(pos[h]+i)%n]-h+n)%n;
        ok=criterion(make_comp(rot));
      }
      yes+=ok;if(!ok&&!interval(b))badirr++;
    }
  }while(next_permutation(b.begin()+1,b.end()));
  cout<<mode<<" n="<<n<<" checked="<<total<<" positive="<<yes
      <<" irreducible_without="<<badirr<<" PASS\n";
}
