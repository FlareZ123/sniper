#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using Key=uint64_t;
using Poly=unordered_map<Key,cpp_int>;

// Elementary-symmetric products e1..e6: four bits per multiplicity.
// Products contain at most 15 factors, so no carry between fields.
constexpr int MAXE=6, MAXPART=15, MAXDEG=45;
int shift[MAXPART+2], width[MAXPART+2];
uint64_t field[MAXPART+2];
uint64_t binom[MAXDEG+1][MAXDEG+1];
int fact[7]={1,1,2,6,24,120,720};

void add_scaled(Poly &a, const Poly &b, const cpp_int& c=1){
    if(c==0)return;
    for(auto const& [k,v]:b){auto &x=a[k];x+=c*v;if(x==0)a.erase(k);}
}
Poly mult(const Poly &a,const Poly &b){
    Poly out;
    for(auto const&[x,u]:a)for(auto const&[y,v]:b)out[x+y]+=u*v;
    for(auto it=out.begin();it!=out.end();)if(it->second==0)it=out.erase(it);else ++it;
    return out;
}
int inversions(const array<int,3>& p){int t=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)t+=p[i]>p[j];return t;}
vector<Poly> hcoeff(){
    vector<Poly> H(7);array<int,3> p{0,1,2};
    do{
        int sign=inversions(p)%2?1:-1; // negative determinant
        for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)for(int z=0;z<=2;z++){
            array<int,3> b{x,y,z};cpp_int c=sign;Key e=0;
            for(int i=0;i<3;i++){int j=i+p[i]+b[i];c*=fact[j]*(b[i]==1?2:1);if(j)e+=Key(1)<<(4*(j-1));}
            auto &a=H[6-x-y-z][e];a+=c;if(a==0)H[6-x-y-z].erase(e);
        }
    }while(next_permutation(p.begin(),p.end()));
    reverse(H.begin(),H.end());return H; // descending c degree
}
Poly hurwitz(const vector<Poly>&H,int k){
    vector<Poly> dp(1<<k);dp[0][0]=1;
    for(int mask=1;mask<(1<<k);mask++){
        int i=k-__builtin_popcount((unsigned)mask);
        for(int j=0;j<k;j++)if(mask&(1<<j)){
            int q=2*j-i+1;if(q<0||q>6)continue;
            int sign=__builtin_popcount((unsigned)(mask&((1<<j)-1)))%2?-1:1;
            add_scaled(dp[mask],mult(H[q],dp[mask^(1<<j)]),sign);
        }
    }return dp.back();
}
void setup(){
    int off=0;
    for(int j=1;j<=MAXPART;j++){
        width[j]=0;while((1<<width[j])<=MAXDEG/j)width[j]++;
        shift[j]=off;field[j]=((Key(1)<<width[j])-1);off+=width[j];
    }assert(off<=64);
    for(int i=0;i<=MAXDEG;i++)for(int j=0;j<=i;j++)binom[i][j]=(j==0||j==i)?1:binom[i-1][j-1]+binom[i-1][j];
}
// Multiply monomial-symmetric polynomial by e_k. For each profile n_j,
// choose s_j existing variables of exponent j to increment, plus s_0
// new variables. Output multiplicities n'_j=n_j-s_j+s_{j-1}.
// A fixed output monomial can arise in product(n'_j choose s_{j-1}) ways.
Poly mul_e(const Poly &P,int k){
    Poly out;out.reserve(P.size()*3+1);
    for(auto const&[lam,a]:P){
        int n[MAXPART+2]{},s[MAXPART+2]{},groups[MAXPART+1],ng=0;
        for(int j=1;j<=MAXPART;j++)if((n[j]=(lam>>shift[j])&field[j]))groups[ng++]=j;
        // k<=6; individual multiplicity coefficient <= choose(45,6)*6! <2^64.
        auto rec=[&](auto&&self,int i,int left)->void{
            if(i==ng){
                s[0]=left;Key mu=0;uint64_t coeff=1;
                for(int j=1;j<=MAXPART;j++){
                    int v=n[j]-s[j]+s[j-1];assert(v>=0&&Key(v)<=field[j]);
                    mu|=Key(v)<<shift[j];coeff*=binom[v][s[j-1]];
                }
                assert(s[MAXPART]==0);out[mu]+=a*coeff;return;
            }
            int j=groups[i];for(int t=0;t<=min(left,n[j]);t++){s[j]=t;self(self,i+1,left-t);}s[j]=0;
        };rec(rec,0,k);
    }
    for(auto it=out.begin();it!=out.end();)if(it->second==0)it=out.erase(it);else ++it;
    return out;
}
// Horner conversion from elementary products into monomial-symmetric basis.
// Smaller e index outside means the highest-degree multiplications use
// smaller k. This changes neither coefficients nor coverage.
Poly convert(const Poly &P){
    if(P.empty())return {};
    int j=MAXE+1;
    for(auto const&[e,a]:P)if(e){int k=__builtin_ctzll(e)/4+1;j=min(j,k);}
    if(j==MAXE+1)return P; // constant key zero
    int sh=4*(j-1),mx=0;vector<Poly> groups(16);
    for(auto const&[e,a]:P){int t=(e>>sh)&15;mx=max(mx,t);groups[t][e-(Key(t)<<sh)]=a;}
    Poly Q;
    for(int t=mx;t>=0;t--){if(!Q.empty())Q=mul_e(Q,j);if(!groups[t].empty())add_scaled(Q,convert(groups[t]));}
    return Q;
}
int length(Key k){int n=0;for(int j=1;j<=MAXPART;j++)n+=(k>>shift[j])&field[j];return n;}
int degree(Key k){int n=0;for(int j=1;j<=MAXPART;j++)n+=j*((k>>shift[j])&field[j]);return n;}
string profile(Key k){string s;for(int j=MAXPART;j>=1;j--)for(unsigned t=0;t<((k>>shift[j])&field[j]);t++)s+=to_string(j)+",";return s;}
void report(const Poly&P,int deg,int cap){
    size_t pos=0,neg=0,shortpos=0;cpp_int sum=0,shortsum=0;int minlen=100;
    for(auto const&[k,v]:P){assert(degree(k)==deg);for(int j=cap+1;j<=MAXPART;j++)assert(((k>>shift[j])&field[j])==0);
        if(v>0){pos++;minlen=min(minlen,length(k));if(length(k)<=4){shortpos++;shortsum+=v;}}
        else if(v<0){if(neg<10)cerr<<"negative "<<profile(k)<<" "<<v<<"\n";neg++;}
        sum+=v;
    }
    cout<<" degree="<<deg<<" positive="<<pos<<" negative="<<neg<<" minlen="<<minlen<<" shortpos="<<shortpos<<" shortsum="<<shortsum<<" sum="<<sum<<flush;
    assert(!neg);assert(shortpos>0);
}
int main(){
    setup();auto H=hcoeff();
    for(int i=0;i<=6;i++){cout<<"H"<<i<<" e_terms="<<H[i].size();report(convert(H[i]),6+i,3);cout<<"\n";}
    for(int k=1;k<=5;k++){
        auto t=chrono::steady_clock::now();auto D=hurwitz(H,k);cout<<"D"<<k<<" e_terms="<<D.size()<<flush;
        report(convert(D),6*k+k*(k+1)/2,3*k);cout<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n"<<flush;
    }
}
