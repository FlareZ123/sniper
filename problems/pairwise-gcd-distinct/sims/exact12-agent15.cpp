#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using LL=long long;
int N,K,M,W;vector<int>A;vector<uint16_t> G;vector<int> loc;vector<vector<int>> divs,maxpp,allpp;vector<U>B,T,PM;vector<vector<U>> adj;vector<int>S,pc;LL nodes[32]{},prunes[8]{};chrono::steady_clock::time_point start;bool found=false;int rootlo=0,roothi=INT_MAX;
inline int g(int a,int b){return G[(size_t)a*M+b];}
inline U* mask(int a,int d){int k=loc[(size_t)a*(N+1)+d];return k<0?nullptr:&B[(size_t)k*W];}
inline U* triple(int a,int b){return &T[((size_t)a*M+b)*W];}
inline U* row(vector<U>&D,int a){return &D[(size_t)a*W];}
inline U* pm(int q){return &PM[(size_t)q*W];}
inline bool test(const vector<U>&C,int v){return C[v>>6]>>(v&63)&1;}
inline void setb(vector<U>&C,int v){C[v>>6]|=1ull<<(v&63);}
inline void clrb(vector<U>&C,int v){C[v>>6]&=~(1ull<<(v&63));}
inline int countb(const vector<U>&C){int n=0;for(U x:C)n+=__builtin_popcountll(x);return n;}
inline int first(const vector<U>&C){for(int i=0;i<W;i++)if(C[i])return i*64+__builtin_ctzll(C[i]);return -1;}
inline bool inter(const U*x,const U*y){for(int i=0;i<W;i++)if(x[i]&y[i])return true;return false;}
inline bool inter3(const U*x,const U*y,const U*z){for(int i=0;i<W;i++)if(x[i]&y[i]&z[i])return true;return false;}
inline void exclude(U*x,U*y){if(y)for(int i=0;i<W;i++)x[i]&=~y[i];}
vector<int> listb(const vector<U>&C){vector<int>v;for(int i=0;i<W;i++){U x=C[i];while(x){int j=__builtin_ctzll(x);v.push_back(i*64+j);x&=x-1;}}return v;}
vector<int> primes_for(int n,bool all=false){vector<int>v;for(int p=2;p*p<=n;p++){if(n%p)continue;int q=1;while(n%p==0){n/=p;q*=p;if(all)v.push_back(q);}if(!all)v.push_back(q);}if(n>1)v.push_back(n);return v;}
void prep(){
 vector<int>tau(N+1);for(int d=1;d<=N;d++)for(int x=d;x<=N;x+=d)tau[x]++;
 for(int x=1;x<=N;x++)if(tau[x]-(2*x>N)>=K-1)A.push_back(x);
 for(;;){vector<int>a;vector<int>ct(N+1);for(int x:A)for(int q:primes_for(x,true))ct[q]++;
 for(int x:A){bool ok=true;for(int q:primes_for(x))if(ct[q]<2){ok=false;break;}if(!ok)continue;set<int>ds;for(int y:A)if(x!=y)ds.insert(gcd(x,y));if((int)ds.size()>=K-1)a.push_back(x);}if(a.size()==A.size())break;A.swap(a);}
 M=A.size();W=(M+63)/64;G.resize((size_t)M*M);loc.assign((size_t)M*(N+1),-1);divs.resize(M);maxpp.resize(M);allpp.resize(M);PM.resize((size_t)(N+1)*W);pc.resize(N+1);int L=0;
 for(int x=0;x<M;x++){maxpp[x]=primes_for(A[x]);allpp[x]=primes_for(A[x],true);for(int q:allpp[x])pm(q)[x>>6]|=1ull<<(x&63);for(int y=0;y<M;y++){int d=gcd(A[x],A[y]);G[(size_t)x*M+y]=d;if(x!=y&&loc[(size_t)x*(N+1)+d]<0){loc[(size_t)x*(N+1)+d]=L++;divs[x].push_back(d);}}}
 B.resize((size_t)L*W);for(int x=0;x<M;x++)for(int y=0;y<M;y++)if(x!=y)mask(x,g(x,y))[y>>6]|=1ull<<(y&63);
 cerr<<"N="<<N<<" K="<<K<<" M="<<M<<" W="<<W<<" labels="<<L<<"\n";
 T.resize((size_t)M*M*W);for(int v=0;v<M;v++)for(int x=0;x<v;x++){U*t=triple(v,x);int d=g(v,x);U*vb=mask(v,d),*xb=mask(x,d);for(int j=0;j<W;j++)t[j]=~(vb[j]|xb[j]);for(int e:divs[v]){if(e==d)continue;U*b=mask(x,e);if(!b)continue;U*a=mask(v,e);for(int j=0;j<W;j++)t[j]&=~(a[j]&b[j]);}t[v>>6]&=~(1ull<<(v&63));t[x>>6]&=~(1ull<<(x&63));copy(t,t+W,triple(x,v));}
 adj.resize(K+1,vector<U>((size_t)M*W));for(int x=0;x<M;x++)for(int y=0;y<M;y++)if(x!=y)row(adj[0],x)[y>>6]|=1ull<<(y&63);
 // Static pair consistency: every pair in a compressed K-set must extend
 // to K-2 vertices in the common compatible-neighbor set with distinct labels.
 vector<U>C(W);for(int x=0;x<M;x++)setb(C,x);
 auto&D=adj[0];LL oldedges=-1;
 for(int round=0;;round++){
   LL edges=0,removed=0;vector<U>P(W);vector<int>seen(N+1);int stamp=0;
   for(int v=0;v<M;v++)if(test(C,v))for(int x=0;x<v;x++)if(test(C,x)&&(row(D,v)[x>>6]>>(x&63)&1)){
     U*r=row(D,v),*u=row(D,x),*t=triple(v,x);int np=0;for(int j=0;j<W;j++){P[j]=C[j]&r[j]&u[j]&t[j];np+=__builtin_popcountll(P[j]);}
     bool ok=np>=K-2;
     if(ok)for(int q:maxpp[v])if(A[x]%q&&!inter(pm(q),P.data())){ok=false;break;}
     if(ok)for(int q:maxpp[x])if(A[v]%q&&!inter(pm(q),P.data())){ok=false;break;}
     int nv=0,nx=0,un=0;
     if(ok){stamp++;for(int d:divs[v])if(inter(mask(v,d),P.data())){nv++;un++;seen[d]=stamp;}if(nv<K-2)ok=false;}
     if(ok){for(int d:divs[x])if(inter(mask(x,d),P.data())){nx++;if(seen[d]!=stamp)un++;}if(nx<K-2||un<2*(K-2))ok=false;}
     if(!ok){r[x>>6]&=~(1ull<<(x&63));u[v>>6]&=~(1ull<<(v&63));removed++;}else edges++;
   }
   bool changed=false;for(int x=0;x<M;x++)if(test(C,x)){U*r=row(D,x);int cnt=0;for(int d:divs[x]){cnt+=inter3(mask(x,d),r,C.data());if(cnt>=K-1)break;}bool ok=cnt>=K-1;if(ok)for(int q:maxpp[x])if(!inter3(pm(q),r,C.data())){ok=false;break;}if(!ok){clrb(C,x);changed=true;}}
   cerr<<"static round "<<round<<" candidates "<<countb(C)<<" edges "<<edges<<" removed "<<removed<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
   if(!removed&&!changed)break;
 }
 for(int x=0;x<M;x++)if(!test(C,x))for(int j=0;j<W;j++)row(D,x)[j]=0;
 for(int x=0;x<M;x++)if(test(C,x))for(int j=0;j<W;j++)row(D,x)[j]&=C[j];
 cerr<<"prep seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
void color(vector<U>&D,vector<U>C,vector<int>&ord,vector<int>&cols){int c=0;while(first(C)>=0){c++;vector<U>Q=C;for(int x=first(Q);x>=0;x=first(Q)){ord.push_back(x);cols.push_back(c);clrb(C,x);clrb(Q,x);U*r=row(D,x);for(int j=0;j<W;j++)Q[j]&=~r[j];}}}
void push(int v){S.push_back(v);for(int q:allpp[v])pc[q]++;}
void pop(){for(int q:allpp[S.back()])pc[q]--;S.pop_back();}
// All extensions must contain a candidate in each mandatory group. Keep a smallest one.
void mandatory(const U*b,const vector<U>&C,vector<U>&best,int&nb){int n=0;for(int j=0;j<W;j++)n+=__builtin_popcountll(b[j]&C[j]);if(n<nb){nb=n;best.resize(W);for(int j=0;j<W;j++)best[j]=b[j]&C[j];}}
// Necessary Hall matching for the need distinct labels at every anchor.
// A label used at one anchor cannot be used at another.
bool hall(const vector<vector<int>>&lab,int need){
 int dep=lab.size();if(dep<2)return true;
 vector<int> labels;for(auto&v:lab)labels.insert(labels.end(),v.begin(),v.end());sort(labels.begin(),labels.end());labels.erase(unique(labels.begin(),labels.end()),labels.end());if((int)labels.size()<dep*need)return false;
 vector<vector<int>> a(dep);for(int i=0;i<dep;i++)for(int x:lab[i])a[i].push_back(lower_bound(labels.begin(),labels.end(),x)-labels.begin());
 vector<int> own(labels.size(),-1),seen(labels.size());int stamp=0;
 auto aug=[&](auto&&self,int s)->bool{for(int j:a[s])if(seen[j]!=stamp){seen[j]=stamp;if(own[j]<0||self(self,own[j])){own[j]=s;return true;}}return false;};
 vector<int>ord(dep);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return a[i].size()<a[j].size();});
 for(int s:ord)for(int k=0;k<need;k++){stamp++;if(!aug(aug,s))return false;}return true;
}
bool reduce(vector<U>&C,vector<U>&D,int need,vector<U>&best,int&nb){
 bool change=true;while(change){change=false;auto V=listb(C);if((int)V.size()<need){prunes[0]++;return false;}
 for(int x:V){U*r=row(D,x);bool ok=true;for(int q:maxpp[x])if(pc[q]==0&&!inter3(pm(q),r,C.data())){ok=false;break;}if(!ok){clrb(C,x);change=true;prunes[1]++;continue;}int cnt=0;for(int d:divs[x]){cnt+=inter3(mask(x,d),r,C.data());if(cnt>=need-1)break;}if(cnt<need-1){clrb(C,x);change=true;prunes[2]++;}}
 for(int s:S){for(int q:maxpp[s])if(pc[q]<2&&!inter(pm(q),C.data())){prunes[3]++;return false;}int cnt=0;for(int d:divs[s]){if(inter(mask(s,d),C.data()))cnt++;if(cnt>=need)break;}if(cnt<need){prunes[4]++;return false;}}
 }
 if(countb(C)<need)return false;
 vector<vector<int>> lab;
 for(int s:S){for(int q:maxpp[s])if(pc[q]<2)mandatory(pm(q),C,best,nb);vector<int>ds;for(int d:divs[s])if(inter(mask(s,d),C.data()))ds.push_back(d);if((int)ds.size()==need)for(int d:ds)mandatory(mask(s,d),C,best,nb);lab.push_back(move(ds));}
 if(!hall(lab,need)){prunes[5]++;return false;}return true;
}
void dfs(vector<U>C,int dep){nodes[dep]++;if(dep==K){for(int x:S)for(int q:maxpp[x])assert(pc[q]>=2);found=true;cout<<"WITNESS";for(int x:S)cout<<" "<<A[x];cout<<"\n";return;}if(found)return;int need=K-dep;auto&D=adj[dep];vector<U>best;int nb=INT_MAX;if(dep&&!reduce(C,D,need,best,nb))return;
 vector<int>ord,col;
 if(dep==0){ord=listb(C);for(int i=0;i<(int)ord.size();i++)col.push_back(i+1);}
 else {color(D,C,ord,col);if(col.empty()||col.back()<need){prunes[6]++;return;}if(nb<INT_MAX){ord=listb(best);col.assign(ord.size(),need);}}
 for(int i=(int)ord.size()-1;i>=0;i--){if(col[i]<need)return;int v=ord[i];if(!test(C,v))continue;clrb(C,v);if(dep==0&&(A[v]<rootlo||A[v]>roothi))continue;
 if(need==1){bool ok=true;for(int q:maxpp[v])if(!pc[q])ok=false;for(int s:S)for(int q:maxpp[s])if(pc[q]<2&&A[v]%q)ok=false;if(ok){push(v);dfs({},dep+1);pop();return;}continue;}
 if(dep==0){cerr<<"root "<<A[v]<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" nodes";for(int j=1;j<K;j++)cerr<<" "<<nodes[j];cerr<<"\n";}
 vector<U>P(W);U*r=row(D,v);for(int j=0;j<W;j++)P[j]=C[j]&r[j];if(countb(P)<need-1)continue;
 auto V=listb(P);auto&E=adj[dep+1];for(int x:V){U*e=row(E,x),*d=row(D,x),*t=triple(v,x);for(int j=0;j<W;j++)e[j]=d[j]&t[j]&P[j];for(int s:S){exclude(e,mask(s,g(v,x)));exclude(e,mask(v,g(s,x)));exclude(e,mask(x,g(v,s)));}}
 push(v);dfs(move(P),dep+1);pop();if(found)return;
 }
}
int main(int argc,char**argv){N=atoi(argv[1]);K=atoi(argv[2]);if(argc>=4)rootlo=atoi(argv[3]);if(argc>=5)roothi=atoi(argv[4]);start=chrono::steady_clock::now();prep();vector<U>C(W);for(int i=0;i<M;i++){U*r=row(adj[0],i);bool ok=false;for(int j=0;j<W;j++)ok|=r[j]!=0;if(ok)setb(C,i);}dfs(C,0);cerr<<"DONE "<<found<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" nodes";for(int i=0;i<=K;i++)cerr<<" "<<nodes[i];cerr<<" prunes";for(LL p:prunes)cerr<<" "<<p;cerr<<"\n";return found?0:1;}
