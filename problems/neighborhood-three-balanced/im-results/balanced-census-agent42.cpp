#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;using Mat=uint64_t;using Code=__uint128_t;
struct Hash { size_t operator()(Code a) const {return hash<uint64_t>{}(uint64_t(a))^(hash<uint64_t>{}(uint64_t(a>>64))*0x9e3779b97f4a7c15ULL);} };
int pc(Mask x){return __builtin_popcount(x);} int first(Mask x){return __builtin_ctz(x);} Mask bit(int i){return Mask(1)<<i;}
using Adj=vector<Mask>;using Cells=vector<Mask>;using Perm=vector<int>;
struct Canon {
 const Adj& A;int n;Code best;bool has=false;
 Cells refine(Cells P){while(true){Cells Q;for(Mask C:P){if(pc(C)==1){Q.push_back(C);continue;}array<pair<uint64_t,Mask>,16> a;int k=0;for(Mask R=C;R;R&=R-1){int v=first(R);uint64_t sig=0;for(Mask D:P)sig=(sig<<4)|pc(A[v]&D);a[k++]={sig,bit(v)};}sort(a.begin(),a.begin()+k);uint64_t prev=a[0].first;Mask group=0;for(int j=0;j<k;j++){if(a[j].first!=prev){Q.push_back(group);group=0;prev=a[j].first;}group|=a[j].second;}Q.push_back(group);}if(Q.size()==P.size())return Q;P=move(Q);}}
 void rec(Cells P){P=refine(move(P));int k=-1,small=n+1;for(int i=0;i<int(P.size());i++)if(pc(P[i])>1&&pc(P[i])<small){small=pc(P[i]);k=i;}if(k<0){Code z=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)z=(z<<1)|bool(A[first(P[i])]&P[j]);if(!has||z<best){has=true;best=z;}return;}Mask C=P[k],seen=0;for(Mask R=C;R;R&=R-1){int v=first(R);bool twin=false;for(Mask S=seen;S;S&=S-1){int w=first(S);if(((A[v]^A[w])&~(bit(v)|bit(w)))==0){twin=true;break;}}if(twin)continue;seen|=bit(v);Cells Q=P;Q[k]=bit(v);Q.insert(Q.begin()+k+1,C^bit(v));rec(move(Q));}}
 Code run(){map<int,Mask> by;for(int i=0;i<n;i++)by[pc(A[i])]|=bit(i);Cells P;for(auto [d,C]:by)P.push_back(C);rec(move(P));return best;}
};
Code canon(const Adj&A){assert(A.size()<=16);return Canon{A,int(A.size()),0,false}.run();}
bool connected(const Adj&A){Mask seen=1,front=1;while(front){int v=first(front);front&=front-1;Mask nxt=A[v]&~seen;seen|=nxt;front|=nxt;}return pc(seen)==int(A.size());}
struct Inner {Code code;Adj A;vector<int>d;vector<Perm> aut;};
map<pair<int,int>,vector<Inner>> icache;
const vector<Inner>& inner(int n,int e){auto key=make_pair(n,e);auto it=icache.find(key);if(it!=icache.end())return it->second;map<Code,Inner> unique;vector<pair<int,int>> E;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)E.push_back({i,j});Adj A(n);function<void(int,int)> rec=[&](int k,int left){if(!left){for(Mask a:A)if(!a)return;Code code=canon(A);if(unique.count(code))return;Inner x{code,A,{},{}};for(auto a:A)x.d.push_back(pc(a));Perm p(n);iota(p.begin(),p.end(),0);do{bool ok=true;for(int i=0;i<n&&ok;i++){if(x.d[i]!=x.d[p[i]]){ok=false;break;}Mask z=0;for(Mask S=A[i];S;S&=S-1)z|=bit(p[first(S)]);if(z!=A[p[i]])ok=false;}if(ok)x.aut.push_back(p);}while(next_permutation(p.begin(),p.end()));unique.emplace(code,move(x));return;}if(int(E.size())-k<left)return;for(int i=k;i<=int(E.size())-left;i++){auto [u,v]=E[i];A[u]|=bit(v);A[v]|=bit(u);rec(i+1,left-1);A[u]^=bit(v);A[v]^=bit(u);}};if(e>=0&&e<=int(E.size()))rec(0,e);vector<Inner> out;for(auto &p:unique)out.push_back(move(p.second));return icache.emplace(key,move(out)).first->second;}
map<pair<vector<int>,vector<int>>,vector<Mat>> mcache;
const vector<Mat>& matrices(const vector<int>& a,const vector<int>& b){auto key=make_pair(a,b);auto it=mcache.find(key);if(it!=mcache.end())return it->second;int m=a.size(),n=b.size();vector<Mat> out;vector<int> rem=b,order(m);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return a[i]>a[j];});vector<vector<Mask>> opts(m);for(int i=0;i<m;i++)for(Mask x=0;x<bit(n);x++)if(pc(x)==a[i])opts[i].push_back(x);function<void(int,Mat)> rec=[&](int k,Mat M){if(k==m){if(all_of(rem.begin(),rem.end(),[](int a){return a==0;}))out.push_back(M);return;}Mask avail=0,must=0;for(int j=0;j<n;j++){if(rem[j]<0||rem[j]>m-k)return;if(rem[j])avail|=bit(j);if(rem[j]==m-k)must|=bit(j);}int i=order[k];for(Mask x:opts[i]){if((x&~avail)||(must&~x))continue;for(Mask S=x;S;S&=S-1)--rem[first(S)];rec(k+1,M|(Mat(x)<<(i*n)));for(Mask S=x;S;S&=S-1)++rem[first(S)];}};if(accumulate(a.begin(),a.end(),0)==accumulate(b.begin(),b.end(),0))rec(0,0);return mcache.emplace(key,move(out)).first->second;}
Mat transform(Mat M,const Perm&p,const Perm&q){int n=q.size();Mask low=bit(n)-1;Mat out=0;for(int i=0;i<int(p.size());i++){Mask row=(M>>(i*n))&low,z=0;for(Mask S=row;S;S&=S-1)z|=bit(q[first(S)]);out|=Mat(z)<<(p[i]*n);}return out;}
using GroupElt=array<const Perm*,3>;using Group=vector<GroupElt>;
template<typename F>void orbits(const vector<Mat>& mats,const Group& group,int i,int j,bool stabilize,F callback){unordered_set<Mat> seen;for(Mat M:mats){if(seen.count(M))continue;Group stab;for(auto &g:group){Mat z=transform(M,*g[i],*g[j]);seen.insert(z);if(stabilize&&z==M)stab.push_back(g);}callback(M,stab);}}
Adj assemble(const Adj&A,const Adj&B,const Adj&C,Mat X,Mat Y,Mat Z){int m=A.size(),n=B.size(),l=C.size();Adj H=A;for(auto a:B)H.push_back(a<<m);for(auto a:C)H.push_back(a<<(m+n));auto add=[&](int i,int j,int a,int b,Mat M){Mask low=bit(b)-1;for(int u=0;u<a;u++){Mask row=(M>>(u*b))&low;H[i+u]|=row<<j;for(Mask S=row;S;S&=S-1)H[j+first(S)]|=bit(i+u);}};add(0,m,m,n,X);add(0,m+n,m,l,Y);add(m,m+n,n,l,Z);return H;}
void run(int n){unordered_set<Code,Hash> codes,conn,cubic,ccubic;uint64_t colored=0,profiles=0;auto start=chrono::steady_clock::now();for(int a=2;a<=n/3;a++)for(int b=a;b<=(n-a)/2;b++){int c=n-a-b;for(int e=(c+1)/2;e<=a*(a-1)/2;e++){for(const Inner&A:inner(a,e))for(const Inner&B:inner(b,e))for(const Inner&C:inner(c,e)){if((a==b&&A.code>B.code)||(b==c&&B.code>C.code))continue;auto &X=matrices(A.d,B.d);auto &Y=matrices(A.d,C.d);auto &Z=matrices(B.d,C.d);if(X.empty()||Y.empty()||Z.empty())continue;profiles++;Group AB;for(auto&p:A.aut)for(auto&q:B.aut)AB.push_back({&p,&q,nullptr});orbits(X,AB,0,1,true,[&](Mat x,const Group&st){Group ABC;for(auto g:st)for(auto&r:C.aut){g[2]=&r;ABC.push_back(g);}orbits(Y,ABC,0,2,true,[&](Mat y,const Group&st2){orbits(Z,st2,1,2,false,[&](Mat z,const Group&){Adj H=assemble(A.A,B.A,C.A,x,y,z);colored++;Code co=canon(H);codes.insert(co);bool con=connected(H);if(con)conn.insert(co);if(all_of(H.begin(),H.end(),[](Mask a){return pc(a)==3;})){cubic.insert(co);if(con)ccubic.insert(co);}});});});}cerr<<"profile "<<n<<" "<<a<<","<<b<<","<<c<<" e="<<e<<" count="<<codes.size()<<" colored="<<colored<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}cout<<n<<" "<<codes.size()<<" "<<conn.size()<<" "<<cubic.size()<<" "<<ccubic.size()<<" "<<colored<<" "<<profiles<<endl;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):6,hi=argc>2?atoi(argv[2]):lo;if(lo<1||hi>14||lo>hi){cerr<<"supported range: 1..14"<<endl;return 1;}for(int n=lo;n<=hi;n++)run(n);}
