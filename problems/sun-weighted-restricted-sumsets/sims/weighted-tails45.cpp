// Exact, finite certificate for the characteristic-zero weighted tail lemmas.
// Compile: g++ -O3 -std=c++17 weighted-tails45.cpp -o tails && ./tails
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
void run(A H,bool strict,int target,int expectU,int expectN,int expectR1,int expectR2,int expectLow2,int expectR3){
    vector<A> V,U;array<int,5>w={0,1,2,3,4};
    do{A v{};int s=0;for(int i=0;i<4;i++){s+=w[i];v[i]=s-i*(i+1)/2;}V.push_back(v);bool ok=true;for(int i=0;i<4;i++)if(v[i]>H[i])ok=false;if(ok&&(!strict||v!=H))U.push_back(v);}while(next_permutation(w.begin(),w.end()));
    set<A> ns;for(A a:U)for(A b:U){A d=sub(a,b);if(*min_element(d.begin(),d.end())<0&&*max_element(d.begin(),d.end())>0)ns.insert(canon(d));}
    vector<A>N(ns.begin(),ns.end());assert(V.size()==120&&(int)U.size()==expectU&&(int)N.size()==expectN);
    int min1=1000;for(A a:N){set<B>s;for(A v:U)s.insert(wedge2(a,v));min1=min(min1,(int)s.size());}assert(min1==expectR1&&min1>target);
    unordered_set<B,Hash> spans;int low2=0;
    for(size_t i=0;i<N.size();i++)for(size_t j=i+1;j<N.size();j++){
        A a=N[i],b=N[j];B k=canon(wedge2(a,b));if(zero(k)||!spans.insert(k).second)continue;
        set<A>s;for(A v:U)s.insert(cross3(a,b,v));
        if((int)s.size()<=target){low2++;bool impossible=false;
            // Every low-count plane has a nonzero nonnegative linear
            // combination of its two stored generators. No positive gap
            // vector can annihilate such a combination. This is a finite
            // search for witnesses, NOT an assumed bound on coefficients.
            for(int h=-8;h<=8;h++)for(int t=-8;t<=8;t++)if(h||t){A d;for(int r=0;r<4;r++)d[r]=h*a[r]+t*b[r];if(!zero(d)&&*min_element(d.begin(),d.end())>=0)impossible=true;}
            assert(impossible);
        }
    }
    assert((int)spans.size()==expectR2&&low2==expectLow2);
    unordered_set<A,Hash> rays;
    for(size_t i=0;i<N.size();i++)for(size_t j=i+1;j<N.size();j++)for(size_t k=j+1;k<N.size();k++){A g=canon(cross3(N[i],N[j],N[k]));if(*min_element(g.begin(),g.end())>0)rays.insert(g);}
    assert((int)rays.size()==expectR3);
    int minimum=1000;vector<A> best;
    for(A g:rays){int D=dot(g,H);int q[120],n=0;for(A v:V){int x=dot(g,v);if(strict?x<D:x<=D)q[n++]=x;}sort(q,q+n);int count=unique(q,q+n)-q;if(count<minimum){minimum=count;best.clear();}if(count==minimum)best.push_back(g);}
    assert(minimum==target&&best.size()==1&&(best[0]==A{1,1,1,1}));
    cout<<"target="<<target<<" V="<<V.size()<<" U="<<U.size()<<" N="<<N.size()<<" rank1_min="<<min1<<" rank2_spans="<<spans.size()<<" excluded_low2="<<low2<<" rank3_rays="<<rays.size()<<" minimum="<<minimum<<" unique_ray=(1,1,1,1)"<<endl;
}
int main(){run({1,2,3,4},true,10,25,115,21,4074,15,6662);run({2,3,4,5},false,15,52,364,42,38372,8,115449);cout<<"ALL ASSERTIONS PASSED"<<endl;}
