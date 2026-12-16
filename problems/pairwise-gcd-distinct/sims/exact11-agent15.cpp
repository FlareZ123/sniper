#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using LL=long long;
int N,K,M,W;vector<int>A;vector<uint16_t> G;vector<int> loc;vector<vector<int>> divs;vector<U>B,T;vector<vector<U>> adj;vector<int>S;LL nodes[32]{};chrono::steady_clock::time_point start;bool found=false;int rootlo=0,roothi=INT_MAX;
inline int g(int a,int b){return G[(size_t)a*M+b];}
inline U* mask(int a,int d){int k=loc[(size_t)a*(N+1)+d];return k<0?nullptr:&B[(size_t)k*W];}
inline U* triple(int a,int b){return &T[((size_t)a*M+b)*W];}
inline U* row(vector<U>&D,int a){return &D[(size_t)a*W];}
inline bool test(const vector<U>&C,int v){return C[v>>6]>>(v&63)&1;}
inline void setb(vector<U>&C,int v){C[v>>6]|=1ull<<(v&63);}
inline void clrb(vector<U>&C,int v){C[v>>6]&=~(1ull<<(v&63));}
inline int countb(const vector<U>&C){int n=0;for(U x:C)n+=__builtin_popcountll(x);return n;}
inline int first(const vector<U>&C){for(int i=0;i<W;i++)if(C[i])return i*64+__builtin_ctzll(C[i]);return -1;}
inline bool inter(const U*x,const U*y){for(int i=0;i<W;i++)if(x[i]&y[i])return true;return false;}
inline void exclude(U*x,U*y){if(y)for(int i=0;i<W;i++)x[i]&=~y[i];}
vector<int> listb(const vector<U>&C){vector<int>v;for(int i=0;i<W;i++){U x=C[i];while(x){int j=__builtin_ctzll(x);v.push_back(i*64+j);x&=x-1;}}return v;}
void prep(){
 for(int x=1;x<=N;x++){int d=0;for(int i=1;i<=x;i++)if(x%i==0 && (i<x||2*x<=N))d++;if(d>=K-1)A.push_back(x);}
 // Iterated necessary distinct-gcd degree condition.
 for(;;){vector<int>a;for(int x:A){set<int>ds;for(int y:A)if(x!=y)ds.insert(gcd(x,y));if((int)ds.size()>=K-1)a.push_back(x);}if(a.size()==A.size())break;A.swap(a);}
 M=A.size();W=(M+63)/64;G.resize((size_t)M*M);loc.assign((size_t)M*(N+1),-1);divs.resize(M);int L=0;
 for(int x=0;x<M;x++){for(int y=0;y<M;y++){int d=gcd(A[x],A[y]);G[(size_t)x*M+y]=d;if(x!=y&&loc[(size_t)x*(N+1)+d]<0){loc[(size_t)x*(N+1)+d]=L++;divs[x].push_back(d);}}}
 B.resize((size_t)L*W);for(int x=0;x<M;x++)for(int y=0;y<M;y++)if(x!=y)mask(x,g(x,y))[y>>6]|=1ull<<(y&63);
 cerr<<"N="<<N<<" K="<<K<<" M="<<M<<" W="<<W<<" labels="<<L<<"\n";
 T.resize((size_t)M*M*W);for(int v=0;v<M;v++)for(int x=0;x<M;x++)if(v!=x){U*t=triple(v,x);int d=g(v,x);for(int y=0;y<M;y++)if(y!=v&&y!=x){int e=g(v,y),f=g(x,y);if(d!=e&&d!=f&&e!=f)t[y>>6]|=1ull<<(y&63);}}
 adj.resize(K+1,vector<U>((size_t)M*W));for(int x=0;x<M;x++)for(int y=0;y<M;y++)if(x!=y)row(adj[0],x)[y>>6]|=1ull<<(y&63);
}
void color(vector<U>&D,vector<U>C,vector<int>&ord,vector<int>&cols){int c=0;while(first(C)>=0){c++;vector<U>Q=C;for(int x=first(Q);x>=0;x=first(Q)){ord.push_back(x);cols.push_back(c);clrb(C,x);clrb(Q,x);U*r=row(D,x);for(int j=0;j<W;j++)Q[j]&=~r[j];}}}
bool reduce(vector<U>&C,vector<U>&D,int need){
 // Repeated degree-in-distinct-labels pruning. Also necessary for anchors.
 if(need<=1)return countb(C)>=need;
 bool change=true;while(change){change=false;auto V=listb(C);if((int)V.size()<need)return false;
 for(int x:V){int cnt=0;U*r=row(D,x);for(int d:divs[x]){U*b=mask(x,d);bool ok=false;for(int j=0;j<W;j++)if(b[j]&r[j]&C[j]){ok=true;break;}cnt+=ok;if(cnt>=need-1)break;}if(cnt<need-1){clrb(C,x);change=true;}}
 for(int s:S){int cnt=0;for(int d:divs[s]){if(inter(mask(s,d),C.data()))cnt++;if(cnt>=need)break;}if(cnt<need)return false;}
 }
 return countb(C)>=need;
}
void dfs(vector<U>C,int dep){nodes[dep]++;if(dep==K){found=true;cout<<"WITNESS";for(int x:S)cout<<" "<<A[x];cout<<"\n";return;}if(found)return;int need=K-dep;auto&D=adj[dep];if(!reduce(C,D,need))return;
 vector<int>ord,col;color(D,C,ord,col);if((int)ord.size()<need)return;
 for(int i=(int)ord.size()-1;i>=0;i--){if(col[i]<need)return;int v=ord[i];if(!test(C,v))continue;clrb(C,v);if(dep==0&&(A[v]<rootlo||A[v]>roothi))continue;
 if(need==1){S.push_back(v);dfs({},dep+1);S.pop_back();return;}
 if(dep==0){cerr<<"root "<<A[v]<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" nodes";for(int j=1;j<K;j++)cerr<<" "<<nodes[j];cerr<<"\n";}
 vector<U>P(W);U*r=row(D,v);for(int j=0;j<W;j++)P[j]=C[j]&r[j];if(countb(P)<need-1)continue;
 auto V=listb(P);auto&E=adj[dep+1];for(int x:V){U*e=row(E,x),*d=row(D,x),*t=triple(v,x);for(int j=0;j<W;j++)e[j]=d[j]&t[j]&P[j];for(int s:S){exclude(e,mask(s,g(v,x)));exclude(e,mask(v,g(s,x)));exclude(e,mask(x,g(v,s)));}}
 S.push_back(v);dfs(move(P),dep+1);S.pop_back();if(found)return;
 }
}
int main(int argc,char**argv){N=atoi(argv[1]);K=atoi(argv[2]);if(argc>=4)rootlo=atoi(argv[3]);if(argc>=5)roothi=atoi(argv[4]);start=chrono::steady_clock::now();prep();vector<U>C(W);for(int i=0;i<M;i++)setb(C,i);dfs(C,0);cerr<<"DONE "<<found<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" nodes";for(int i=0;i<=K;i++)cerr<<" "<<nodes[i];cerr<<"\n";return found?0:1;}
