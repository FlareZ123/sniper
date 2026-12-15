// Exact extension of A121/A131 tail certificates to n=8,9,10.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using A=array<int,4>; using B=array<int,6>;
template<size_t N> array<int,N> canon(array<int,N> a){int g=0; for(int x:a)g=gcd(g,x);if(!g)return a;for(int x:a)if(x){if(x<0)g=-g;break;}for(int&x:a)x/=g;return a;}
template<size_t N> bool zero(const array<int,N>&a){return all_of(a.begin(),a.end(),[](int x){return x==0;});}
struct Hash {template<size_t N> size_t operator()(const array<int,N>&a) const {size_t h=0;for(int x:a)h=h*1000003u+static_cast<uint32_t>(x);return h;}};
int dot(A a,A b){int s=0;for(int i=0;i<4;i++)s+=a[i]*b[i];return s;}
A sub(A a,A b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
B wedge2(A a,A b){B w{};int k=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)w[k++]=a[i]*b[j]-a[j]*b[i];return w;}
int minor3(A a,A b,A c,int i,int j,int k){return a[i]*(b[j]*c[k]-b[k]*c[j])-a[j]*(b[i]*c[k]-b[k]*c[i])+a[k]*(b[i]*c[j]-b[j]*c[i]);}
A cross3(A a,A b,A c){return {minor3(a,b,c,1,2,3),-minor3(a,b,c,0,2,3),minor3(a,b,c,0,1,3),-minor3(a,b,c,0,1,2)};}
vector<pair<int,A>> run(A H,int target){
 vector<A> V,U;array<int,5>w={0,1,2,3,4};do{A v{};int s=0;for(int i=0;i<4;i++){s+=w[i];v[i]=s-i*(i+1)/2;}V.push_back(v);bool ok=true;for(int i=0;i<4;i++)if(v[i]>H[i])ok=false;if(ok)U.push_back(v);}while(next_permutation(w.begin(),w.end()));
 set<A> ns;for(A a:U)for(A b:U){A d=sub(a,b);if(*min_element(d.begin(),d.end())<0&&*max_element(d.begin(),d.end())>0)ns.insert(canon(d));}
 vector<A>N(ns.begin(),ns.end());int min1=1000;for(A a:N){set<B>s;for(A v:U)s.insert(wedge2(a,v));min1=min(min1,(int)s.size());}assert(min1>target);
 cerr<<"U="<<U.size()<<" N="<<N.size()<<" rank1_min="<<min1<<endl;
 unordered_set<B,Hash> spans;int low2=0;
 for(size_t i=0;i<N.size();i++)for(size_t j=i+1;j<N.size();j++){
  A a=N[i],b=N[j];B k=canon(wedge2(a,b));if(zero(k)||!spans.insert(k).second)continue;
  set<A>s;for(A v:U)s.insert(cross3(a,b,v));if((int)s.size()<=target){low2++;bool impossible=false;for(int h=-8;h<=8;h++)for(int t=-8;t<=8;t++)if(h||t){A d;for(int r=0;r<4;r++)d[r]=h*a[r]+t*b[r];if(!zero(d)&&*min_element(d.begin(),d.end())>=0)impossible=true;}if(!impossible){cerr<<"Unexcluded rank-2 plane count="<<s.size()<<" h=";for(int z:a)cerr<<z<<",";cerr<<" k=";for(int z:b)cerr<<z<<",";cerr<<endl;abort();}}
 }
 cerr<<"rank2_spans="<<spans.size()<<" excluded_low2="<<low2<<endl;
 unordered_set<A,Hash> rays;for(size_t i=0;i<N.size();i++)for(size_t j=i+1;j<N.size();j++)for(size_t k=j+1;k<N.size();k++){A g=canon(cross3(N[i],N[j],N[k]));if(*min_element(g.begin(),g.end())>0)rays.insert(g);}
 vector<pair<int,A>> small;int minimum=1000;for(A g:rays){int D=dot(g,H);int q[120],n=0;for(A v:V){int x=dot(g,v);if(x<=D)q[n++]=x;}sort(q,q+n);int count=unique(q,q+n)-q;minimum=min(minimum,count);if(count<=target)small.emplace_back(count,g);}sort(small.begin(),small.end());cout<<"target="<<target<<" V="<<V.size()<<" U="<<U.size()<<" N="<<N.size()<<" rank1_min="<<min1<<" rank2_spans="<<spans.size()<<" excluded_low2="<<low2<<" rank3_rays="<<rays.size()<<" minimum="<<minimum<<" small="<<small.size()<<endl;for(auto [c,g]:small){cout<<c<<": ";for(int z:g)cout<<z<<",";cout<<endl;}return small;
}


// Literal loss spectrum of a consecutive-weight block with given integer gaps.
vector<int> block(const vector<int>&g){int n=g.size()+1;vector<int>w(n);iota(w.begin(),w.end(),0);set<int>s;do{int sum=0,L=0;for(int i=0;i<n-1;i++){sum+=w[i];L+=(sum-i*(i+1)/2)*g[i];}s.insert(L);}while(next_permutation(w.begin(),w.end()));return {s.begin(),s.end()};}
// All six-weight fibers, first weight d fixed, boundary loss d*z.
array<vector<int>,6> fibers(A s){array<set<int>,6>sets;array<int,6>w={0,1,2,3,4,5};do{int sum=w[0],L=0;for(int i=1;i<5;i++){sum+=w[i];L+=(sum-i*(i+1)/2)*s[i-1];}sets[w[0]].insert(L);}while(next_permutation(w.begin(),w.end()));array<vector<int>,6>out;for(int d=0;d<6;d++)out[d]={sets[d].begin(),sets[d].end()};return out;}
int threshold(const vector<int>&g){int D=0;for(int i=0;i<(int)g.size();i++)D+=(i+1)*g[i];return D;}
// Full exact subset-DP: state is the set of weights already used in the prefix.
int exactDP(const vector<int>&g,int D){int m=g.size()+1,N=1<<m,words=(D+63)/64;vector<int>sum(N),size(N);for(int a=1;a<N;a++){int bit=__builtin_ctz((unsigned)a),b=a&(a-1);sum[a]=sum[b]+bit;size[a]=size[b]+1;}vector<uint64_t>dp(size_t(N)*words);dp[0]=1;for(int a=0;a<N-1;a++){auto src=&dp[size_t(a)*words];for(unsigned left=(N-1)^a;left;left&=left-1){int bit=__builtin_ctz(left),b=a|(1<<bit),i=size[b];int shift=i==m?0:(sum[b]-i*(i-1)/2)*g[i-1];assert(shift>=0);if(shift>=D)continue;int q=shift/64,r=shift%64;auto dst=&dp[size_t(b)*words];for(int j=0;j+q<words;j++){uint64_t v=src[j];dst[j+q]|=v<<r;if(r&&j+q+1<words)dst[j+q+1]|=v>>(64-r);}}}auto end=&dp[size_t(N-1)*words];if(D%64)end[words-1]&=(1ULL<<(D%64))-1;int count=0;for(int j=0;j<words;j++)count+=__builtin_popcountll(end[j]);return count;}
using I=long long;
struct Report{I patterns=0,prefixes=0,skipped=0,cases=0,blocks=0,dp=0,eq=0;int min=1000000,maxD=0,maxS=0,maxZ=0;};
void bounded(int n,A s,Report&rep){int k=n-4,W=n*(n+1)/2,P=(k-1)*k/2,C=W-P;vector<int>sg(s.begin(),s.end());auto F=fibers(s);auto B=block(sg);assert(B==F[0]);int c=B.size(),R=B.back(),H=0;for(int i=0;i<4;i++)H+=(k+1+i)*s[i];assert(c>=21&&c<=C&&R<=H);int t1=upper_bound(F[1].begin(),F[1].end(),H)-F[1].begin();assert(t1>=C-c+1);assert(P+1+2*(c-1)>W);bool interval=(c==R+1);if(!interval)assert(2*c>W);int Smax=interval?W-c:R;rep.patterns++;rep.maxS=max(rep.maxS,Smax);
 vector<int>x(k-1,1);auto recurse=[&](auto&&self,int i,int S)->void{if(i==k-1){rep.prefixes++;auto P0=block(x);int q=upper_bound(P0.begin(),P0.end(),S)-P0.begin();assert(q>=P+1&&P0[q-1]==S);set<int>qb;for(int j=0;j<q;j++)for(int b:B)qb.insert(P0[j]+b);if((int)qb.size()>W){rep.skipped++;return;}vector<int>pre(x.begin(),x.end()-1);auto P1=block(pre);int zmax=S+R;rep.maxZ=max(rep.maxZ,zmax);for(int z=1;z<=zmax;z++){rep.cases++;int D=S+k*z+H;rep.maxD=max(rep.maxD,D);vector<unsigned char>seen(D);int count=0;auto add=[&](int a){if(a<D&&!seen[a]){seen[a]=1;count++;}};for(int a:P0){for(int b:B)add(a+b);if(count>W)break;}if(count<=W)for(int a:P1){for(int d=0;d<6;d++)for(int b:F[d])add(a+d*z+b);if(count>W)break;}if(count>W){rep.blocks++;rep.min=min(rep.min,count);continue;}vector<int>g=x;g.push_back(z);g.insert(g.end(),s.begin(),s.end());assert(threshold(g)==D);count=exactDP(g,D);rep.dp++;rep.min=min(rep.min,count);bool ap=all_of(g.begin(),g.end(),[](int a){return a==1;});if(count<W||(count==W&&!ap)){cerr<<"FAIL n="<<n<<" count="<<count<<" D="<<D<<" g=";for(int a:g)cerr<<a<<",";cerr<<endl;abort();}if(ap){assert(count==W);rep.eq++;}}return;}int remaining=0;for(int j=i+1;j<k-1;j++)remaining+=j+1;for(int a=1;S+(i+1)*a+remaining<=Smax;a++){x[i]=a;self(self,i+1,S+(i+1)*a);}};recurse(recurse,0,0);
}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):8;assert(n>=8&&n<=10);int k=n-4,W=n*(n+1)/2,P=(k-1)*k/2,C=W-P;auto rays=run({k+1,k+2,k+3,k+4},C);Report rep;for(auto [c,s]:rays){assert((int)block(vector<int>(s.begin(),s.end())).size()==c);bounded(n,s,rep);}assert(rep.eq==1&&rep.min==W);cout<<"n="<<n<<" W="<<W<<" C="<<C<<" patterns="<<rep.patterns<<" prefixes="<<rep.prefixes<<" skip="<<rep.skipped<<" bounded_cases="<<rep.cases<<" block_success="<<rep.blocks<<" exactDP="<<rep.dp<<" maxS="<<rep.maxS<<" maxZ="<<rep.maxZ<<" maxD="<<rep.maxD<<" min="<<rep.min<<" equality="<<rep.eq<<endl;}
