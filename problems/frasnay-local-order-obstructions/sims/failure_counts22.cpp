// Independent exact small-degree checker. No random or floating-point tests.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using I=uint64_t;
using P=vector<int>;
I fac(int n){I v=1;for(int i=1;i<=n;++i)v*=i;return v;}
vector<P> perms(int n){P p(n);iota(p.begin(),p.end(),0);vector<P> v;do{v.push_back(p);}while(next_permutation(p.begin(),p.end()));return v;}
P compose(const P&a,const P&b){P c;for(int x:b)c.push_back(a[x]);return c;}
P inverse(const P&p){P q(p.size());for(int i=0;i<(int)p.size();++i)q[p[i]]=i;return q;}
int image(const P&p,int s){int v=0;for(int i=0;i<(int)p.size();++i)if((s>>i)&1)v|=1<<p[i];return v;}
vector<int> lengths(const P&h){int seen=0;vector<int> l;for(int i=0;i<(int)h.size();++i)if(!((seen>>i)&1)){int k=0,x=i;do{seen|=1<<x;++k;x=h[x];}while(x!=i);l.push_back(k);}sort(l.begin(),l.end());return l;}
I h_formula(const P&h){int r=h.size(),all=(1<<r)-1;I v=0;for(int k=1;k<r;++k){int s=(1<<k)-1,t=image(h,s);if(t==s||t==(all^s))v+=(1+(2*k==r))*fac(k)*fac(r-k);}return v;}
I d_formula(const P&h){int r=h.size();auto l=lengths(h);vector<I> a(r+1);a[0]=1;bool even=true;for(int d:l){for(int k=r;k>=d;--k)a[k]+=a[k-d];even&=d%2==0;}I v=0;for(int k=1;k<r;++k)v+=a[k]*fac(k)*fac(r-k);if(even)v+=(I(1)<<l.size())*fac(r/2)*fac(r/2);return v;}
I d_brute(const P&h){int r=h.size(),all=(1<<r)-1;I v=0;for(int s=1;s<all;++s){int t=image(h,s);if(t==s||t==(all^s)){int k=__builtin_popcount((unsigned)s);v+=fac(k)*fac(r-k);}}return v;}
I exact_group(const vector<int>& gens,const vector<vector<int>>& prod){int n=prod.size();vector<unsigned char> seen(n);vector<int> q{0};seen[0]=1;for(size_t i=0;i<q.size();++i){for(int g:gens){int j=prod[q[i]][g];if(!seen[j]){seen[j]=1;q.push_back(j);}}}return q.size();}
// Global order is a permutation of 0,...,r, with r distinguished. For a
// positive omission i, its chart is 0,...,r-1 with i replaced by r.
// h is the exceptional inverse rank map on the positive labels.
vector<P> actual_generators(const P&theta,const P&h){int r=h.size();vector<P> result;for(int i=0;i<=r;++i){P q;for(int x:theta)if(x!=i)q.push_back(i==r?h[x]:(x==r?i:x));result.push_back(q);}return result;}
void literal(int r){auto ps=perms(r),orders=perms(r+1);map<P,int> ix;for(int i=0;i<(int)ps.size();++i)ix[ps[i]]=i;vector<vector<int>> prod(ps.size(),vector<int>(ps.size()));for(int i=0;i<(int)ps.size();++i)for(int j=0;j<(int)ps.size();++j)prod[i][j]=ix.at(compose(ps[i],ps[j]));I cases=0;int all=(1<<r)-1;for(const P&h:ps){I badH=0,badD=0;for(const P&theta:orders){P t;int s=0,k=0;bool left=true;for(int x:theta){if(x==r){left=false;continue;}t.push_back(x);if(left){s|=1<<x;++k;}}auto q=actual_generators(theta,h);auto ti=inverse(t);vector<int> H,D;for(const P&p:q){H.push_back(ix.at(p));D.push_back(ix.at(compose(p,ti)));}I gh=exact_group(H,prod),gd=exact_group(D,prod);I expH=fac(r),expD=fac(r);if(k>0&&k<r){int hs=image(h,s),ts=image(t,s);bool ph=hs==s||hs==(all^s),pt=ts==s||ts==(all^s);if(ph)expD=fac(k)*fac(r-k)*(1+(hs!=s));if(ph&&pt)expH=fac(k)*fac(r-k)*(1+(hs!=s||ts!=s));}assert(gh==expH&&gd==expD);badH+=(gh!=fac(r));badD+=(gd!=fac(r));++cases;}assert(badH==h_formula(h));assert(badD==d_formula(h));}cout<<"r="<<r<<" literal group-size cases="<<cases<<" PASS\n";}
void counts(int r){auto ps=perms(r);int m=r/2;I minH=fac(r+1),minD=fac(r+1),maxH=0,maxD=0;int universalH=0,universalD=0;for(const P&h:ps){I H=h_formula(h),D=d_formula(h);assert(D==d_brute(h));if(H)minH=min(minH,H);else ++universalH;if(D)minD=min(minD,D);else ++universalD;maxH=max(maxH,H);maxD=max(maxD,D);if(r%2==0){bool opt=D==2*fac(m)*fac(m);auto l=lengths(h);bool opttype=l.size()==1||(m%2&&l==vector<int>{m,m});assert(opt==opttype);}else{auto l=lengths(h);assert((D==0)==(l.size()==1));assert((D==2*fac(m)*fac(m+1))==(l==vector<int>{m,m+1}));}}
I expectedH=r%2?fac(m)*fac(m+1):fac(m-1)*fac(m+1);I expectedD=r%2?2*fac(m)*fac(m+1):2*fac(m)*fac(m);assert(minH==expectedH&&minD==expectedD);assert(maxH==h_formula(ps[0]));assert(maxD==I(r-1)*fac(r));assert(universalD==(r%2?int(fac(r-1)):0));cout<<"r="<<r<<" charts="<<ps.size()<<" min_nonzero_H="<<minH<<" min_nonzero_D="<<minD<<" universal_H="<<universalH<<" universal_D="<<universalD<<" PASS\n";}
int main(){for(int r=3;r<=5;++r)literal(r);for(int r=3;r<=8;++r)counts(r);}
