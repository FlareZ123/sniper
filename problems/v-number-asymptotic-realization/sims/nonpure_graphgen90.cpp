// Canonical graph generation up to a fixed edge bound.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
int n;int adj[10];
int pc(U x){return __builtin_popcountll(x);}
U canon(vector<int> cells){
 while(true){
  bool changed=false;vector<int> nc;
  for(int cell:cells){
   if(!(cell&(cell-1))){nc.push_back(cell);continue;}
   map<U,int> groups;
   for(int m=cell;m;m&=m-1){int v=__builtin_ctz(m);U key=0;for(int a:cells)key=(key<<4)|pc(adj[v]&a);groups[key]|=1<<v;}
   changed|=groups.size()>1;for(auto [k,b]:groups)nc.push_back(b);
  }
  cells.swap(nc);if(!changed)break;
 }
 int c=-1;for(int i=0;i<(int)cells.size();i++)if(pc(cells[i])>1&&(c<0||pc(cells[i])<pc(cells[c])))c=i;
 if(c<0){U ans=0;for(int i=0,k=0;i<n;i++)for(int j=i+1;j<n;j++,k++)if(adj[__builtin_ctz(cells[i])]&cells[j])ans|=1ULL<<k;return ans;}
 U ans=~0ULL;int tried=0;
 for(int m=cells[c];m;m&=m-1){int v=__builtin_ctz(m);bool twin=false;for(int t=tried;t;t&=t-1){int w=__builtin_ctz(t);if(((adj[v]^adj[w])&~((1<<v)|(1<<w)))==0){twin=true;break;}}
  if(twin)continue;tried|=1<<v;
  vector<int> nc=cells;nc[c]^=1<<v;nc.insert(nc.begin()+c,1<<v);ans=min(ans,canon(move(nc)));
 }
 return ans;
}
U canonical(U G,int n0){n=n0;fill(adj,adj+n,0);for(int i=0,k=0;i<n;i++)for(int j=i+1;j<n;j++,k++)if(G>>k&1){adj[i]|=1<<j;adj[j]|=1<<i;}return canon({(1<<n)-1});}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):9,maxd=argc>2?atoi(argv[2]):16;assert(N>=1&&N<=10);vector<U> gs={0};
 for(int k=2;k<=N;k++){unordered_set<U> next;for(U g:gs){U base=0;vector<int> ids;for(int i=0,t=0,u=0;i<k-1;i++){for(int j=i+1;j<k-1;j++,t++,u++)if(g>>t&1)base|=1ULL<<u;ids.push_back(u++);}int d0=pc(g);for(int a=0;a<1<<(k-1);a++)if(d0+pc(a)<=maxd){U h=base;for(int m=a;m;m&=m-1)h|=1ULL<<ids[__builtin_ctz(m)];next.insert(canonical(h,k));}}
 gs.assign(next.begin(),next.end());sort(gs.begin(),gs.end());cerr<<"order "<<k<<" reps "<<gs.size()<<"\n";
 }
 if(N==9&&maxd==16)assert(gs.size()==87911);
 for(U x:gs)cout<<x<<"\n";
}
