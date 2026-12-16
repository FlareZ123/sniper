// Exact family and exceptional-region structured search.
// g++ -std=c++20 -O3 realization_pair_agent25.cpp -o realize
// ./realize family ; for n in {8..14}; do ./realize pair $n 250000; done
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <random>
#include <string>
#include <vector>
using namespace std; using U=uint32_t;
using A=vector<U>;
void add(A&a,int i,int j){a[i]|=1U<<j;a[j]|=1U<<i;}
array<int,4> calc(const A&a){int n=a.size();U f=(1U<<n)-1;vector<U>cl(f+1);vector<char>ir(f+1);int lo=n,hi=0,z=n,up=0;for(U s=f;;--s){cl[s]=s;for(U t=s;t;t&=t-1){U w=a[countr_zero(t)]&~s;if(has_single_bit(w)){cl[s]=cl[s|w];break;}}if(!s)break;}for(U s=0;s<=f;++s){bool ok=true;for(U t=s;t;t&=t-1){U x=t&-t;if(cl[s^x]&x){ok=false;break;}}if(ok){ir[s]=1;if(cl[s]==f){z=min(z,popcount(s));up=max(up,popcount(s));}}}for(U s=0;s<=f;++s)if(ir[s]){bool max=true;for(U t=f^s;t;t&=t-1)if(ir[s|(t&-t)]){max=false;break;}if(max){lo=min(lo,popcount(s));hi=std::max(hi,popcount(s));}}return {lo,z,up,hi};}
U cl(const A&a,U s){bool ch=true;while(ch){ch=false;for(U t=s;t;t&=t-1){U w=a[countr_zero(t)]&~s;if(has_single_bit(w)){s|=w;ch=true;}}}return s;}
bool ir(const A&a,U s){for(U t=s;t;t&=t-1){U x=t&-t;if(cl(a,s^x)&x)return false;}return true;}
bool maxir(const A&a,U s){if(!ir(a,s))return false;U f=(1U<<a.size())-1;for(U t=f^s;t;t&=t-1)if(ir(a,s|(t&-t)))return false;return true;}
void family(){int count=0;for(int m=2;m<=7;++m)for(int r=2;r<=8;++r)for(int q=0;q<6;++q){int p=2*m+2*q,n=p+r+1;if(n>22)continue;A a(n);for(int i=1;i<p;++i)add(a,i,i+1);for(int i=1;i<2*m;i+=2)add(a,0,i);for(int i=p+1;i<n;++i)add(a,0,i);array<int,4>exp={2,r,m+r-1,m+r+q-1};if(calc(a)!=exp){cerr<<"FAIL "<<m<<" "<<r<<" "<<q<<"\n";exit(1);}++count;}cout<<"PASS fan family "<<count<<" max order 22\n";}
void pairtest(int n,int iters){mt19937_64 g(20261202+n);long long passed=0,well=0;for(int it=0;it<iters;++it){int c=2+g()%(n-3);A a(n);vector<int>st(c),end(c,1000),term={0,1};for(int j=2;j<c;++j){int k=g()%2;int p=term[k];add(a,p,j);end[p]=j;st[j]=j;term[k]=j;}for(int i=0;i<c;++i)for(int j=i+1;j<c;++j)if(st[i]<end[j]&&st[j]<end[i]&&g()%100<45)add(a,i,j);for(int i:term){for(int j=c;j<n;++j)if(g()%100<45)add(a,i,j);if(popcount(a[i]>>c)==1){for(int j=c;j<n;++j)if(!((a[i]>>j)&1)){add(a,i,j);break;}}}int pp=5+g()%50;for(int i=c;i<n;++i)for(int j=i+1;j<n;++j)if(g()%100<pp)add(a,i,j);if(any_of(a.begin(),a.end(),[](U x){return !x;}))continue;if(cl(a,3)!=((1U<<c)-1)||!maxir(a,3))continue;++passed;auto r=calc(a);if(r[0]==2&&r[1]>=3&&r[2]==r[1]){++well;if(r[3]>=r[1]+2){cout<<"FOUND n="<<n<<" b="<<r[1]<<" d="<<r[3]<<" C="<<c<<" masks:";for(auto v:a)cout<<" "<<v;cout<<"\n";return;}}}cout<<"n="<<n<<" iters="<<iters<<" maximal="<<passed<<" well="<<well<<" none\n";}
int main(int argc,char**argv){if(argc==2&&string(argv[1])=="family")family();else if(argc==4&&string(argv[1])=="pair")pairtest(stoi(argv[2]),stoi(argv[3]));else return 1;}
