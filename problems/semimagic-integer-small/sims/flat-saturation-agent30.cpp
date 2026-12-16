// Agent 30, 2026-12-01. Exact enumeration of permutation-spanned flats.
// g++ -O3 -std=c++17 flat-saturation-agent30.cpp -o flat && ./flat
#include <array>
#include <vector>
#include <map>
#include <unordered_map>
#include <algorithm>
#include <iostream>
#include <numeric>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int P=65537,D=10;
using V=array<int,D>; using B=array<int,D>;
vector<V> ps;
int inv[P];
int mod(int64_t x,int p=P){x%=p;return x<0?x+p:x;}

// The supplied basis has rank r over Q. Test its rank over a prime p.
int rankmod(const B&inds,int r,int p){
    V a[10]; for(int i=0;i<r;i++){a[i]=ps[inds[i]];for(auto&v:a[i])v=mod(v,p);}
    int z=0;
    for(int j=0;j<D&&z<r;j++){
        int k=z;while(k<r&&!a[k][j])k++;if(k==r)continue;
        swap(a[k],a[z]);int v=a[z][j];
        for(k=z+1;k<r;k++)if(a[k][j]){
            int c=a[k][j];
            for(int l=j;l<D;l++)a[k][l]=mod(int64_t(v)*a[k][l]-int64_t(c)*a[z][l],p);
        }
        z++;
    }
    return z;
}
struct Flat{B inds{};bool sat=false;};
struct Quot{array<V,24> a;int det;};

// Simultaneously reduce all permutation vectors modulo span(basis), over F_P.
// det is the product of pivots, hence a nonzero maximal minor up to sign.
Quot quotient(const B& inds,int r){
    Quot q{};copy(ps.begin(),ps.end(),q.a.begin());int det=1;
    for(int z=0;z<r;z++){
        V b=q.a[inds[z]];int j=0;while(j<D&&!b[j])j++;assert(j<D);
        det=mod(int64_t(det)*b[j]);int x=inv[b[j]];
        for(int&v:b)v=mod(int64_t(v)*x);
        for(int i=0;i<24;i++)if(q.a[i][j]){
            int c=q.a[i][j];
            for(int l=j;l<D;l++)q.a[i][l]=mod(q.a[i][l]-int64_t(c)*b[l]);
        }
    }
    q.det=det;return q;
}

// Smith determinantal divisor = gcd of all maximal minors.
// It divides this pivot minor. Prime-by-prime full rank certifies saturation.
bool sat(const B&inds,int r,int det){
    det=min(det,P-det);assert(det>0&&det<=(1<<r));
    for(int p=2;p*p<=det;p++)if(det%p==0){
        if(rankmod(inds,r,p)<r)return false;
        while(det%p==0)det/=p;
    }
    return det==1||rankmod(inds,r,det)==r;
}
int main(){
    for(int i=2;i*i<=P;i++)assert(P%i);
    inv[1]=1;for(int i=2;i<P;i++)inv[i]=P-int(int64_t(P/i)*inv[P%i]%P);
    array<int,4> p{0,1,2,3};
    do{
        V v{};for(int i=0;i<3;i++)if(p[i]<3)v[3*i+p[i]]=1;
        v[9]=1;ps.push_back(v);
    }while(next_permutation(p.begin(),p.end()));
    const uint64_t expected[11]={1,24,276,1970,9528,31372,66609,79086,43482,7813,1};
    unordered_map<uint32_t,Flat> level;
    level[0]=Flat{B{},true};
    for(int r=0;r<10;r++){
        unordered_map<uint32_t,Flat> next;
        for(auto&[mask,f]:level){
            auto q=quotient(f.inds,r);map<V,uint32_t>groups;
            for(int i=0;i<24;i++){
                V v=q.a[i];int j=0;while(j<D&&!v[j])j++;
                if(j==D){assert(mask>>i&1);continue;}
                assert(!(mask>>i&1));
                int s=inv[v[j]];for(int k=j;k<D;k++)v[k]=mod(int64_t(v[k])*s);
                groups[v]|=1u<<i;
            }
            // One group for each projective line in the quotient.
            // Every rank-(r+1) extension is therefore visited.
            for(auto&[v,grp]:groups){
                uint32_t m=mask|grp;auto it=next.find(m);
                if(it!=next.end()&&it->second.sat)continue;
                Flat g=f;g.inds[r]=__builtin_ctz(grp);g.sat=false;
                if(f.sat){
                    int j=0;while(j<D&&!q.a[g.inds[r]][j])j++;
                    for(uint32_t rem=grp;rem;rem&=rem-1){
                        int i=__builtin_ctz(rem);g.inds[r]=i;
                        int det=mod(int64_t(q.det)*q.a[i][j]);
                        if(sat(g.inds,r+1,det)){g.sat=true;break;}
                    }
                }
                if(it==next.end())next.emplace(m,g);
                else if(g.sat)it->second=g;
            }
        }
        uint64_t bad=0;for(auto&[m,f]:next)bad+=!f.sat;
        cout<<"rank "<<r+1<<" flats "<<next.size()<<" no saturated basis "<<bad<<"\n";
        assert(next.size()==expected[r+1]&&bad==0);
        level.swap(next);
    }
}
