#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
struct Solver {
 int n,states; vector<U> adj,D,M,W; vector<unsigned char> wc,memo; vector<int> p3;
 Solver(const vector<U>& a):n((int)a.size()),adj(a){states=1;p3.resize(n);for(int i=0;i<n;i++){p3[i]=states;states*=3;}D.resize(states);M.resize(states);W.resize(states);wc.resize(states);memo.assign(states,255);for(int s=0;s<states;s++){int q=s;U d=0,m=0,w=0;for(int i=0;i<n;i++){int x=q%3;q/=3;if(x==1)d|=1u<<i;else if(x==2)m|=1u<<i;else w|=1u<<i;}D[s]=d;M[s]=m;W[s]=w;wc[s]=__builtin_popcount(w);}}
 unsigned char f(int s){if(!wc[s])return memo[s]=0;if(memo[s]!=255)return memo[s];int t=(wc[s]&1)?0:1;U own=0,opp=0,w=W[s];for(int i=0;i<n;i++)if((D[s]|M[s])>>i&1){U q=adj[i]&w;if(q&&!(q&(q-1))){if((t==0?D[s]:M[s])>>i&1)own|=q;else opp|=q;}}U safe=w&~(own|opp),legal=safe?(safe|own):w;int best=-1,bs=-1;while(legal){U bit=legal&-legal;legal^=bit;int i=__builtin_ctz(bit);int child=f(s+p3[i]*(t==0?1:2));int a=(child>>4)&15,b=child&15;if(own&bit){if(t==0)++a;else ++b;}int sc=t==0?16*a+b:16*b+a;if(sc>bs)bs=sc,best=16*a+b;}assert(best>=0&&best<256);return memo[s]=best;}
 int total(){int x=f(0);return ((x>>4)&15)+(x&15);}
};
bool connected(const vector<U>&a){U seen=1;while(1){U q=seen;for(int i=0;i<(int)a.size();i++)if(seen>>i&1)q|=a[i];if(q==seen)return seen==((1u<<a.size())-1);seen=q;}}
vector<vector<U>> classes(int n){vector<pair<int,int>>edges;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)edges.push_back({i,j});map<uint64_t,vector<U>> reps;vector<int>p(n);iota(p.begin(),p.end(),0);for(U mask=0;mask<(1u<<edges.size());mask++){vector<U>a(n);for(int k=0;k<(int)edges.size();k++)if(mask>>k&1){auto [i,j]=edges[k];a[i]|=1u<<j;a[j]|=1u<<i;}if(!connected(a))continue;uint64_t best=ULLONG_MAX;do{uint64_t code=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++)code=(code<<1)|((a[p[i]]>>p[j])&1);best=min(best,code);}while(next_permutation(p.begin(),p.end()));reps.emplace(best,a);}vector<vector<U>>out;for(auto&x:reps)out.push_back(x.second);return out;}
vector<U> joinG(const vector<U>&a,const vector<U>&b){int n=a.size(),m=b.size();U am=(1u<<n)-1,bm=(1u<<m)-1;vector<U>r;for(U x:a)r.push_back(x|(bm<<n));for(U x:b)r.push_back((x<<n)|am);return r;}
int main(int argc,char**argv){
 if(argc!=2)return 2;int n=atoi(argv[1]);if(n<3||n>5)return 2;
 auto G=classes(n),H=classes(6);
 cerr<<"isomorphism classes: n"<<n<<"="<<G.size()<<" n6="<<H.size()<<"\n";
 vector<int>fg,fh;for(auto&a:G)fg.push_back(Solver(a).total());for(auto&b:H)fh.push_back(Solver(b).total());
 int mx=0,tested=0;for(int i=0;i<(int)G.size();i++)for(int j=0;j<(int)H.size();j++){
  int fj=Solver(joinG(G[i],H[j])).total();int ex=fj-fg[i]-fh[j];mx=max(mx,ex);tested++;
  if(ex>0){cout<<"COUNTER "<<n<<"x6 i="<<i<<" j="<<j<<" excess="<<ex<<"\n";return 1;}
 }
 cout<<n<<"x6 nonisomorphic joins="<<tested<<" max force excess="<<mx<<" PASS\n";
}
