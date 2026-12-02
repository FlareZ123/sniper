// Self-contained exact certificate for maximal induced cycle orders 6,7;
// six-cycle external row lower bound. Build: g++ -O3 -std=c++17 file.cpp -o check
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);} int low(U x){return __builtin_ctzll(x);}
U bit(int i){return U(1)<<i;} U full(int n){return bit(n)-1;}
void edge(vector<U>&r,int i,int j){r[i]|=bit(j);r[j]|=bit(i);}
vector<U> comps(const vector<U>&r,U W){vector<U>C;while(W){U S=W&-W,T=S;while(T){int v=low(T);T&=T-1;U b=r[v]&W&~S;S|=b;T|=b;}W^=S;C.push_back(S);}return C;}
int edges(const vector<U>&r,U W){int e=0;for(U b=W;b;b&=b-1)e+=pc(r[low(b)]&W);return e/2;}
bool tree(const vector<U>&r,U W){return W&&edges(r,W)==pc(W)-1&&comps(r,W).size()==1;}
void subsets(int n,int k,const function<void(U)>& f){if(!k){f(0);return;}for(U x=full(k);x<bit(n);){f(x);U a=x&-x,b=x+a;x=b|(((b^x)/a)>>2);}}
vector<U> add(const vector<U>&r,U p){auto s=r;int n=r.size();s.push_back(p);for(int i=0;i<n;i++)if(p&bit(i))s[i]|=bit(n);return s;}
U targets(const vector<U>&r,U W){U T=0,B=full(r.size())^W;for(U C:comps(r,W))for(U b=B;b;b&=b-1){U h=r[low(b)]&C;if(pc(h)==1)T|=h;}return T;}
bool clear(const vector<U>&r,U W){while(W){U T=targets(r,W);if(!T)return false;W^=T;}return true;}
// All necessary cycle-triple witnesses. Pair constraints from an induced l-tree.
vector<U> cycle(int l){vector<U>r(l);for(int i=0;i<l;i++)edge(r,i,(i+1)%l);return r;}
vector<U> core(int l){auto c=cycle(l);set<U>ss;for(int i=0;i<l;i++)for(int j=0;j<l;j++)if(j!=i&&j!=(i+1)%l&&j!=(i+l-1)%l&&j!=(i+2)%l)ss.insert(bit(i)|bit((i+1)%l)|bit(j));vector<U>S(ss.begin(),ss.end()),r=c;for(U a:S)r=add(r,a);int n=r.size();vector<pair<int,int>>unknown;int forced[2]={};for(int i=l;i<n;i++)for(int j=l;j<i;j++){int ok=3;for(int e=0;e<2;e++){auto t=add(add(c,S[i-l]),S[j-l]|(e?bit(l):0));for(int a=0;a<l;a++)for(int b=0;b<a;b++)if(tree(t,full(l+2)^bit(a)^bit(b)))ok&=~(1<<e);}assert(ok);if(ok==3)unknown.push_back({i,j});else{forced[ok==2]++;if(ok==2)edge(r,i,j);}}cout<<"cycle "<<l<<" n="<<n<<" pairs absent="<<forced[0]<<" present="<<forced[1]<<" open="<<unknown.size()<<'\n';
// For each subset with only one unresolved pair, a forbidden tree under one
// assignment fixes that pair. Iterate; check the resulting core is tree-free.
while(!unknown.empty()){vector<int>req(unknown.size(),-1);subsets(n,l,[&](U W){int id=-1;for(int i=0;i<(int)unknown.size();i++){auto[a,b]=unknown[i];if((W&(bit(a)|bit(b)))==(bit(a)|bit(b))){if(id!=-1)return;id=i;}}if(id<0){assert(!tree(r,W));return;}auto[a,b]=unknown[id];auto s=r;edge(s,a,b);bool t0=tree(r,W),t1=tree(s,W);assert(!(t0&&t1));if(t0||t1){int e=t0;assert(req[id]<0||req[id]==e);req[id]=e;}});vector<pair<int,int>>rest;int pos=0,neg=0;for(int i=0;i<(int)unknown.size();i++){auto[a,b]=unknown[i];if(req[i]<0)rest.push_back({a,b});else if(req[i]){edge(r,a,b);pos++;}else neg++;}cout<<"  unit edges +"<<pos<<" -"<<neg<<" open="<<rest.size()<<'\n';assert(rest.size()<unknown.size());unknown=rest;}
subsets(n,l,[&](U W){assert(!tree(r,W));});return r;}
struct Forest{U S;vector<U>C;};
vector<Forest> forests(const vector<U>&r,int k){vector<Forest>F;subsets(r.size(),k,[&](U S){auto C=comps(r,S);if(edges(r,S)==k-(int)C.size())F.push_back({S,C});});return F;}
void forbid(vector<uint8_t>&bad,const vector<U>&C,int i,U selected,U freebits){if(i==(int)C.size()){for(U s=freebits;;s=(s-1)&freebits){bad[selected|s]=1;if(!s)break;}return;}for(U b=C[i];b;b&=b-1)forbid(bad,C,i+1,selected|(b&-b),freebits);}
int pairallow(const vector<Forest>&F,U p,U q){int ok=3;for(auto&f:F){int a=pc(p&f.S),b=pc(q&f.S),e=(int)f.C.size()+1-a-b;if(e<0||e>1||!(ok&(1<<e)))continue;bool conn=e,good=true;for(U C:f.C){bool x=p&C,y=q&C;if(!x&&!y){good=false;break;}if(x&&y)conn=true;}if(good&&conn&&a+e&&b+e)ok&=~(1<<e);if(!ok)break;}return ok;}
void bound6(const vector<U>&r){int N=r.size();assert(N==18);U F=full(N);auto F5=forests(r,5),F4=forests(r,4);vector<uint8_t>bad(bit(N));for(auto&f:F5)forbid(bad,f.C,0,0,F^f.S);vector<U>A;for(U p=0;p<=F;p++)if(!bad[p])A.push_back(p);int M=A.size();cout<<"forests 5="<<F5.size()<<" 4="<<F4.size()<<" rows="<<M<<'\n';assert(M==278);vector<vector<int>>P(M,vector<int>(M));for(int i=0;i<M;i++)for(int j=0;j<M;j++)P[i][j]=pairallow(F4,A[i],A[j]);
// Zero rows cannot reach the core; closed-neighborhood rows are true twins.
set<U>excluded{0};for(int v=0;v<N;v++)excluded.insert(r[v]|bit(v));vector<int>active(M,1);for(int i=0;i<M;i++){if(excluded.count(A[i]))active[i]=0;for(int j=0;j<M;j++){if(!A[i]&&A[j])assert(!(P[i][j]&2));for(int v=0;v<N;v++)if(A[i]==(r[v]|bit(v)))assert(!(P[i][j]&(1<<(1-!!(A[j]&bit(v))))));}}
cout<<"nonzero nonclone rows="<<accumulate(active.begin(),active.end(),0)<<'\n';
set<vector<int>>base;vector<set<vector<int>>>rules(M);for(U W=1;W<F;W++){if(comps(r,W).size()!=1)continue;U T=targets(r,W);if(!T||T==W||!clear(r,W))continue;for(U b=W^T;b;b&=b-1){U t=b&-b;vector<int>C;for(int j=0;j<M;j++)if(active[j]&&(A[j]&W)==t)C.push_back(j);base.insert(C);}}
set<int>required;for(auto&C:base){assert(!C.empty());if(C.size()==1)required.insert(C[0]);}cout<<"core clauses="<<base.size()<<" singleton types="<<required.size()<<'\n';
vector<U>scopes;for(int k=1;k<=5;k++)subsets(N,k,[&](U S){scopes.push_back(S);});for(int i=0;i<M;i++)if(active[i]){auto s=add(r,A[i]);for(U S:scopes){U W=S|bit(N);if(comps(s,W).size()!=1)continue;U T=targets(s,W);if(!T||T==W||!clear(s,W))continue;for(U b=W^T;b;b&=b-1){int v=low(b),e=v==N;U target=e?0:bit(v);vector<int>C;for(int j=0;j<M;j++)if(active[j]&&(P[i][j]&(1<<e))&&(A[j]&S)==target)C.push_back(j);rules[i].insert(C);}}}
size_t nr=0;for(auto&R:rules)nr+=R.size();cout<<"one-row clauses="<<nr<<'\n';
while(true){int del=0;set<int>newreq;for(int i=0;i<M;i++)if(active[i]){bool invalid=false;for(int q:required)if(!P[i][q])invalid=true;for(auto&C:rules[i])if(none_of(C.begin(),C.end(),[&](int j){return active[j];}))invalid=true;if(invalid){assert(!required.count(i));active[i]=0;del++;}}auto unit=[&](const vector<int>&C){int only=-1,n=0;for(int j:C)if(active[j]){only=j;n++;}assert(n);if(n==1&&!required.count(only))newreq.insert(only);};for(auto&C:base)unit(C);for(int i:required)for(auto&C:rules[i])unit(C);for(int i:newreq)required.insert(i);cout<<"pass deleted="<<del<<" added="<<newreq.size()<<" required="<<required.size()<<" active="<<accumulate(active.begin(),active.end(),0)<<'\n';if(!del&&newreq.empty())break;}
assert(required.size()==84);cout<<"conditional minimum order >= "<<N+required.size()<<'\n';}
int main(){auto r=core(6);bound6(r);core(7);cout<<"PASS\n";}
