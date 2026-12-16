// Exact rational (1,2,3) four-pencil degree-ten obstruction over GF(4).
// GF(4) digits 0,1,w,w+1; w^2=w+1; low two bits constant coefficient.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std; using U=uint32_t;using L=uint64_t;using P=array<L,2>;using M=array<int,4>;
constexpr L MASK=0x5555555555555555ULL;constexpr int Q=4;
L sc(L x,int a){if(!a)return 0;if(a==1)return x;L lo=x&MASK,hi=(x>>1)&MASK,y=hi|((lo^hi)<<1);return a==2?y:y^x;}
int fm(int a,int b){return sc(a,b);}
int inv(int a){assert(a>0&&a<4);return a==1?1:5-a;}
int deg(L a){return a?(63-__builtin_clzll(a))/2:-1;}
int lc(L a){assert(a);return (a>>(2*deg(a)))&3;}
L monic(L a){return sc(a,inv(lc(a)));}
L mul(L a,L b){L r=0;assert(deg(a)+deg(b)<32);for(int j=0;b;j++,b>>=2)if(b&3)r^=sc(a,b&3)<<(2*j);return r;}
L rem(L a,L b){int k=deg(b),v=inv(lc(b));for(int j=deg(a);j>=k;j=deg(a))a^=sc(b,fm(lc(a),v))<<(2*(j-k));return a;}
L gcdp(L a,L b){while(b){L c=rem(a,b);a=b;b=c;}return monic(a);}
L divexact(L a,L b){assert(lc(b)==1);L r=0;int k=deg(b);for(int j=deg(a);j>=k;j=deg(a)){int v=lc(a);r|=L(v)<<(2*(j-k));a^=sc(b,v)<<(2*(j-k));}assert(!a);return r;}
vector<L> basis(vector<L>a){L b[32]={};for(L x:a){for(int k=deg(x);k>=0;k--)if(b[k])x^=sc(b[k],(x>>(2*k))&3);if(!x)continue;int k=deg(x);x=monic(x);for(int j=k+1;j<32;j++)if(b[j])b[j]^=sc(x,(b[j]>>(2*k))&3);b[k]=x;}vector<L>r;for(int k=0;k<32;k++)if(b[k])r.push_back(b[k]);return r;}
P canon(L a,L b){auto v=basis({a,b});assert(v.size()==2);L g=gcdp(v[0],v[1]);L p=divexact(v[0],g),r=divexact(v[1],g);r^=sc(p,(r>>(2*deg(p)))&3);return {p,r};}
vector<U> coeff[5];vector<array<int,2>> lines[5];
void geom(){for(int d:{2,3,4}){vector<int>pi(1<<(2*d),-1);for(U x=1;x<(1U<<(2*d));x++)if(lc(x)==1){pi[x]=coeff[d].size();coeff[d].push_back(x);}for(int i=0;i<d;i++)for(int j=i+1;j<d;j++)for(U x=0;x<(1U<<(2*i));x++)for(U y=0;y<(1U<<(2*(j-1)));y++){U a=(1U<<(2*i))|x,b=1U<<(2*j);U n=y;for(int k=0;k<j;k++)if(k!=i){b|=(n&3)<<(2*k);n>>=2;}assert(pi[a]>=0&&pi[b]>=0);lines[d].push_back({pi[a],pi[b]});}assert(lines[d].size()==(d==2?1:d==3?21:357));}}
vector<L> pts(const vector<L>&b){int d=b.size();assert(d>=2&&d<=4);vector<L>r;for(U a:coeff[d]){L z=0;for(int i=0;i<d;i++)z^=sc(b[i],(a>>(2*i))&3);assert(z&&lc(z)==1);r.push_back(z);}return r;}
P ratiop(L a,L b){L g=gcdp(a,b);return {monic(divexact(a,g)),monic(divexact(b,g))};}
set<P> quot(const vector<L>&a,const vector<L>&b){set<P>r;for(L u:pts(a))for(L v:pts(b))r.insert(ratiop(u,v));return r;}
vector<L> prod(P a,P b){return basis({mul(a[0],b[0]),mul(a[0],b[1]),mul(a[1],b[0]),mul(a[1],b[1])});}
vector<P> pencils(int d){vector<P> out;for(int i=0;i<d;i++)for(U x=0;x<(1U<<(2*i));x++)for(U y=0;y<(1U<<(2*(d-1)));y++){L a=(1ULL<<(2*i))|x,b=1ULL<<(2*d);U n=y;for(int k=0;k<d;k++)if(k!=i){b|=L(n&3)<<(2*k);n>>=2;}if(gcdp(a,b)==1)out.push_back({a,b});}assert(out.size()==(1U<<(4*(d-1))));return out;}
L powp(L a,int n){L z=1;while(n--)z=mul(z,a);return z;}
L transf(L p,M m,int d){L a=m[1]|(m[0]<<2),b=m[3]|(m[2]<<2),z=0;for(int i=0;i<=d;i++){int c=(p>>(2*i))&3;if(c)z^=sc(mul(powp(a,i),powp(b,d-i)),c);}return z;}
P transf(P p,M m,int d){auto a=canon(transf(p[0],m,d),transf(p[1],m,d));assert(deg(a[1])==d);return a;}
vector<M> group;P A={1,4};
vector<L> carrier(P t,P B){auto [u,v]=t;return basis({v,v<<2,mul(u,B[0]),mul(u,B[1])});}
set<P> badtriples(P B){auto T=quot({1,4},{B[0],B[1]});assert(T.size()==25);set<P> out;for(P t:T){auto W=carrier(t,B);assert(W.size()==3);auto p=pts(W);for(auto l:lines[3])out.insert(canon(p[l[0]],p[l[1]]));}return out;}
vector<pair<P,P>> orbits(){auto Bs=pencils(2),Cs=pencils(3);for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++)for(int d=0;d<4;d++){M m={a,b,c,d};if(!(fm(a,d)^fm(b,c)))continue;int i=0;while(!m[i])i++;if(m[i]==1)group.push_back(m);}assert(group.size()==60);using T=array<L,4>;set<T>all,seen;for(P B:Bs){auto bad=badtriples(B);int n=0;for(P C:Cs)if(!bad.count(C)){all.insert({B[0],B[1],C[0],C[1]});n++;}cerr<<"B="<<B[0]<<","<<B[1]<<" good_cubic="<<n<<"\n";}vector<pair<P,P>>res;for(T t:all)if(!seen.count(t)){P B={t[0],t[1]},C={t[2],t[3]};set<T>o;for(M g:group){P b=transf(B,g,2),c=transf(C,g,3);T v={b[0],b[1],c[0],c[1]};assert(all.count(v));o.insert(v);}for(auto x:o)assert(seen.insert(x).second);res.push_back({B,C});cerr<<"ORBIT "<<res.size()-1<<" B="<<B[0]<<","<<B[1]<<" C="<<C[0]<<","<<C[1]<<" size="<<o.size()<<"\n";}assert(seen==all);cerr<<"TRIPLES "<<all.size()<<" ORBITS "<<res.size()<<"\n";return res;}
vector<P> allfour;map<P,int> index4;
void initfour(){for(int d=1;d<=5;d++)for(P p:pencils(d)){index4[p]=allfour.size();allfour.push_back(p);}assert(allfour.size()==69905);}
struct Cover{set<array<L,4>>seen;vector<char>marked;L visits=0;Cover():marked(allfour.size(),0){}void visit(vector<L>W){assert(W.size()==4);L g=W[0];for(int i=1;i<4&&g!=1;i++)g=gcdp(g,W[i]);if(g!=1){for(L &x:W)x=divexact(x,g);W=basis(W);}assert(deg(W.back())<=6);array<L,4>a{W[0],W[1],W[2],W[3]};if(!seen.insert(a).second)return;visits++;auto p=pts(W);for(auto l:lines[4]){P v=canon(p[l[0]],p[l[1]]);if(deg(v[1])<=5){auto it=index4.find(v);assert(it!=index4.end());marked[it->second]=1;}}}};
vector<P> goodfour(P B,P C,L &visits){auto T=quot({1,4},{B[0],B[1]}),Rc=quot(prod(A,C),prod(B,C));assert(T.size()==25);Cover cv;for(P t:Rc)if(!T.count(t)){auto W=carrier(t,B);assert(W.size()==4);cv.visit(W);}for(P t:T){auto W=carrier(t,B);assert(W.size()==3);auto wp=pts(W),cp=pts({C[0],C[1]});for(L w:wp)for(L c:cp){L d=c==C[0]?C[1]:C[0];vector<L>V;for(L z:W)V.push_back(mul(z,c));V.push_back(mul(w,d));auto W4=basis(V);assert(W4.size()==4);cv.visit(W4);}}vector<P>out;for(int i=0;i<(int)allfour.size();i++)if(!cv.marked[i]){assert(deg(allfour[i][1])==5);out.push_back(allfour[i]);}visits=cv.visits;return out;}
constexpr L MON=1ULL<<20,MASK10=MON-1;
L mulmod(L a,L b,L f){return rem(mul(a,b),f);}
L powmod(L a,L n,L f){L z=1;while(n){if(n&1)z=mulmod(z,a,f);a=mulmod(a,a,f);n>>=1;}return z;}
bool irr10(L f){return powmod(4,1ULL<<20,f)==4&&gcdp(powmod(4,1ULL<<10,f)^4,f)==1&&gcdp(powmod(4,1ULL<<4,f)^4,f)==1;}
struct Stats{L relations=0,clusters=0,irrclusters=0,subfields=0,irrsubfields=0;};
Stats sieve(const vector<P>&a){Stats s;for(int i=0;i<(int)a.size();i++){auto [p,r]=a[i];vector<U>v;v.reserve((a.size()-1)*48);for(int j=0;j<(int)a.size();j++)if(i!=j){auto [t,u]=a[j];L A=mul(p,t),B=mul(p,u),C=mul(r,t),D=mul(r,u);assert(deg(D)==10&&lc(D)==1);D^=MON;for(int y=0;y<4;y++)for(int z=0;z<4;z++)for(int x=0;x<4;x++)if(x!=fm(y,z))v.push_back(D^sc(A,x)^sc(B,y)^sc(C,z));}assert(v.size()==(a.size()-1)*48);s.relations+=v.size();sort(v.begin(),v.end());for(size_t k=0,l=0;k<v.size();k=l){l=k+1;while(l<v.size()&&v[l]==v[k])l++;if(l-k<4)continue;s.clusters++;if(irr10(v[k]|MON)){s.irrclusters++;cout<<"CLUSTER p="<<p<<" r="<<r<<" f="<<v[k]<<" neighbors="<<l-k<<"\n";}}L pp=mul(p,p),pr=mul(p,r),rr=mul(r,r);for(int tr=0;tr<4;tr++)for(int no=0;no<4;no++){bool good=true;for(int x=0;x<4;x++)if(!(fm(x,x)^fm(tr,x)^no))good=false;if(!good)continue;s.subfields++;L f=rr^sc(pr,tr)^sc(pp,no);assert(deg(f)==10&&lc(f)==1);if(irr10(f)){s.irrsubfields++;cout<<"SUBFIELD p="<<p<<" r="<<r<<" f="<<(f^MON)<<"\n";}}}return s;}
int main(int argc,char**argv){geom();initfour();auto o=orbits();int start=argc>1?stoi(argv[1]):0,stop=argc>2?stoi(argv[2]):o.size();assert(0<=start&&start<=stop&&stop<=(int)o.size());for(int i=start;i<stop;i++){auto [B,C]=o[i];auto st=chrono::steady_clock::now();L visits;auto good=goodfour(B,C,visits);auto s=sieve(good);cout<<"RESULT orbit="<<i<<" B="<<B[0]<<","<<B[1]<<" C="<<C[0]<<","<<C[1]<<" visits="<<visits<<" good="<<good.size()<<" relations="<<s.relations<<" clusters="<<s.clusters<<" irrclusters="<<s.irrclusters<<" subfields="<<s.subfields<<" irrsubfields="<<s.irrsubfields<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;}cout<<"DONE "<<start<<":"<<stop<<" of "<<o.size()<<endl;}
