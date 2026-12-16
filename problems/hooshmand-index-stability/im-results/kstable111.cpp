
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
int n,K;
vector<vector<int>> T;
vector<int> inv;
vector<U> adj;
int minsz,maxsz;
U full;
void bk(U p,U x,int k){
 if(minsz!=100 && minsz!=maxsz)return;
 if(!(p|x)){minsz=min(minsz,k);maxsz=max(maxsz,k);return;}
 U px=p|x;int best=-1,pv=-1;
 while(px){int i=__builtin_ctzll(px);px&=px-1;int s=__builtin_popcountll(p&adj[i]);if(s>best)best=s,pv=i;}
 U todo=p&~adj[pv];
 while(todo){
 int v=__builtin_ctzll(todo);U b=1ull<<v;todo^=b;
 bk(p&adj[v],x&adj[v],k+1);p^=b;x|=b;
 if(minsz!=100 && minsz!=maxsz)return;
 }
}
pair<int,int> sizes(U D,bool left){
 adj.assign(n,full);
 while(D){int d=__builtin_ctzll(D);D&=D-1;for(int x=0;x<n;x++)adj[x]^=1ull<<(left?T[x][d]:T[d][x]);}
 minsz=100;maxsz=0;
 bk(adj[0],0,1);
 return {minsz,maxsz};
}
int main(int argc,char**argv){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 bool fullcheck=argc>1&&string(argv[1])=="full";
 int cases;cin>>cases>>K;
 for(int tc=0;tc<cases;tc++){
 cin>>n;full=n==64?~0ull:(1ull<<n)-1;
 T.assign(n,vector<int>(n));inv.resize(n);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){cin>>T[i][j];if(T[i][j]==0)inv[i]=j;}
 vector<int>A{0};unordered_map<U,pair<int,int>> R,L;
 bool fail=false;
 function<void(int)>go=[&](int a){
 if(fail)return;
 if((int)A.size()==K){
 U d=0,e=0;for(int x:A)for(int y:A){d|=1ull<<T[inv[x]][y];if(fullcheck)e|=1ull<<T[x][inv[y]];}
 if(!R.count(d))R[d]=sizes(d,false);
 auto [lo,hi]=R[d];
 if(lo!=hi){cout<<"UNSTABLE";for(int x:A)cout<<" "<<x;cout<<" : "<<lo<<" "<<hi<<"\n";fail=true;return;}
 if(fullcheck){if(!L.count(e))L[e]=sizes(e,true);auto [l,h]=L[e];if(l!=lo||h!=hi){cout<<"NOT FULL";for(int x:A)cout<<" "<<x;cout<<" : "<<lo<<" "<<hi<<" vs "<<l<<" "<<h<<"\n";fail=true;return;}}
 return;
 }
 for(int i=a;i<=n-(K-A.size());i++){A.push_back(i);go(i+1);A.pop_back();if(fail)return;}
 };
 go(1);if(!fail)cout<<"STABLE "<<R.size()<<" "<<L.size()<<"\n";
 }
}
