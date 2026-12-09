// Independent exact DP counting for the nine-vertex robust-critical seed.
// g++ -O3 -std=c++17 -mavx2 b52.cpp -o b52 && ./b52
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <vector>
#include <immintrin.h>
using namespace std;
using Vec=array<uint8_t,64>;
using Perm=array<int,4>;
using T3=array<int,3>; using T5=array<int,5>;
struct ARec{Vec v;T3 t;};
int dot(const Vec&a,const Vec&b){
    const auto one=_mm256_set1_epi16(1);
    auto t0=_mm256_madd_epi16(_mm256_maddubs_epi16(_mm256_loadu_si256((const __m256i*)a.data()),_mm256_loadu_si256((const __m256i*)b.data())),one);
    auto t1=_mm256_madd_epi16(_mm256_maddubs_epi16(_mm256_loadu_si256((const __m256i*)(a.data()+32)),_mm256_loadu_si256((const __m256i*)(b.data()+32))),one);
    auto t=_mm256_add_epi32(t0,t1); auto s=_mm_add_epi32(_mm256_castsi256_si128(t),_mm256_extracti128_si256(t,1));
    s=_mm_add_epi32(s,_mm_shuffle_epi32(s,0x4e));s=_mm_add_epi32(s,_mm_shuffle_epi32(s,0xb1));return _mm_cvtsi128_si32(s);
}
bool le(const Vec&a,const Vec&b){
    auto a0=_mm256_loadu_si256((const __m256i*)a.data()),b0=_mm256_loadu_si256((const __m256i*)b.data());
    auto a1=_mm256_loadu_si256((const __m256i*)(a.data()+32)),b1=_mm256_loadu_si256((const __m256i*)(b.data()+32));
    auto z=_mm256_or_si256(_mm256_subs_epu8(a0,b0),_mm256_subs_epu8(a1,b1));
    return _mm256_testz_si256(z,z);
}
struct Search{
    int q,K,F,N; vector<Perm>P; vector<T3> boundary; vector<vector<int>> conj;
    vector<uint8_t> Bcount; vector<ARec>Aall,A;
    Search(int q0):q(q0),F((1<<q)-1){
        Perm p={0,1,2,3};do{P.push_back(p);}while(next_permutation(p.begin(),p.begin()+q));K=P.size();
        for(int k=0;k<q;k++)for(int i=0;i<q;i++)for(int j=0;j<q;j++)if(i!=k&&j!=k)boundary.push_back({i,j,k});N=boundary.size();
        conj.assign(K,vector<int>(K)); for(int s=0;s<K;s++)for(int a=0;a<K;a++){
            Perm c={0,1,2,3};for(int i=0;i<q;i++)c[P[s][i]]=P[s][P[a][i]];
            conj[s][a]=find(P.begin(),P.end(),c)-P.begin();assert(conj[s][a]<K);
        }
        // Precompute number of colorings of 0-4-5-8-0 for all four admissible masks,
        // with 58 the only twisted cycle edge. For each valid assignment, increment
        // exactly the mask quadruples containing its four colors.
        Bcount.assign(K*(1<<(4*q)),0);
        for(int h=0;h<K;h++)for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(x!=y)
        for(int z=0;z<q;z++)if(y!=z)for(int w=0;w<q;w++)if(w!=x&&w!=P[h][z])
        for(int a=1<<x;a<=F;a=(a+1)|(1<<x))for(int b=1<<y;b<=F;b=(b+1)|(1<<y))
        for(int c=1<<z;c<=F;c=(c+1)|(1<<z))for(int d=1<<w;d<=F;d=(d+1)|(1<<w)){
            auto idx=index(h,a,b,c,d);assert(Bcount[idx]<255);Bcount[idx]++;
        }
        for(int a=0;a<K;a++)for(int b=0;b<K;b++)for(int c=0;c<K;c++)Aall.push_back({av({a,b,c}),{a,b,c}});
        auto sorted=Aall;sort(sorted.begin(),sorted.end(),[](auto&a,auto&b){int x=accumulate(a.v.begin(),a.v.end(),0),y=accumulate(b.v.begin(),b.v.end(),0);return x!=y?x<y:a.v<b.v;});
        for(auto&r:sorted){bool dominated=false;for(auto&s:A)if(le(s.v,r.v)){dominated=true;break;}if(!dominated)A.push_back(r);}
        cout<<"q="<<q<<" A tuples="<<Aall.size()<<" Pareto vectors="<<A.size()<<"\n";
    }
    size_t index(int h,int a,int b,int c,int d){return (size_t(h)<<(4*q))|(a<<(3*q))|(b<<(2*q))|(c<<q)|d;}
    Vec av(T3 t){Vec v{};int n=0;for(auto [i,j,k]:boundary){
        int count=0;for(int x=0;x<q;x++)if(x!=k&&x!=P[t[0]][i])for(int y=0;y<q;y++)if(y!=k&&y!=P[t[1]][x]&&y!=P[t[2]][j])count++;v[n++]=count;
    }return v;}
    Vec bv(T5 t){Vec v{};int n=0;for(auto [i,j,k]:boundary){
        // B chords 03,14,38,58,56. 03 maps 0->3; 56 maps 5->6.
        int a=F^(1<<i);for(int x=0;x<q;x++)if(P[t[0]][x]==j)a&=~(1<<x);
        int b=F^(1<<P[t[1]][i]);int c=F;for(int x=0;x<q;x++)if(P[t[4]][x]==k)c&=~(1<<x);
        int d=F^(1<<P[t[2]][j]);v[n++]=Bcount[index(t[3],a,b,c,d)];
    }return v;}
    bool representative(T5 t){for(int s=0;s<K;s++){T5 u{};for(int j=0;j<5;j++)u[j]=conj[s][t[j]];if(u<t)return false;}return true;}
    void run(){
        uint64_t reps=0,all=0,checks=0,bad=0;int best=1000000000;T3 wa{};T5 wb{};map<int,uint64_t>hist;
        for(int a=0;a<K;a++){
            bool first=true;for(int s=0;s<K;s++)if(conj[s][a]<a)first=false;if(q==4&&!first)continue;
            for(int b=0;b<K;b++)for(int c=0;c<K;c++)for(int d=0;d<K;d++)for(int e=0;e<K;e++){
                T5 t={a,b,c,d,e};if(q==4&&!representative(t))continue;reps++;
                if(q==4){int stab=0;for(int s=0;s<K;s++){bool fixed=true;for(int j=0;j<5;j++)if(conj[s][t[j]]!=t[j]){fixed=false;break;}stab+=fixed;}assert(K%stab==0);all+=K/stab;}else all++;
                auto v=bv(t);
                for(auto&r:q==3?Aall:A){int value=dot(r.v,v);checks++;
                    if(q==3){hist[value]++;if(value==0){bad++;assert((r.t==T3{})&&(t==T5{}));}}
                    if(value<best){best=value;wa=r.t;wb=t;}
                }
            }
            cout<<"first="<<a<<" cumulative reps="<<reps<<" best="<<best<<endl;
        }
        uint64_t total=1;for(int i=0;i<5;i++)total*=K;assert(all==total);
        cout<<"q="<<q<<" B reps="<<reps<<" all="<<all<<" dot checks="<<checks<<" exact minimum="<<best<<" A tuple";for(int a:wa)cout<<" "<<a;cout<<" B tuple";for(int a:wb)cout<<" "<<a;cout<<"\n";
        if(q==3){assert(bad==1);cout<<"q3 histogram";for(auto [x,c]:hist)cout<<" "<<x<<":"<<c;cout<<"\n";assert(hist[4]==63);}
        else{
            cout<<"canonical="<<dot(av({0,0,0}),bv({0,0,0,0,0}))<<" transposition45 not tree normalized; all moving chord witnesses below\n";
            for(int a:wa){for(int i=0;i<q;i++)cout<<P[a][i];cout<<" ";}for(int a:wb){for(int i=0;i<q;i++)cout<<P[a][i];cout<<" ";}cout<<"\n";
        }
    }
};
int main(){Search(3).run();Search(4).run();cout<<"PASS\n";}
