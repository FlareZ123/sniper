// Exact consecutive-interlacing certificate for the normalized antiprism families.
// g++ -O3 -std=c++17 antiprism107.cpp -lgmpxx -lgmp -o antiprism107
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
#include <algorithm>
using Z=mpz_class; using P=std::vector<Z>; using M=std::vector<P>;
void primitive(P& p){
    while(!p.empty()&&p.back()==0)p.pop_back();
    if(p.empty())return;
    Z h=0;
    for(auto& c:p){mpz_gcd(h.get_mpz_t(),h.get_mpz_t(),c.get_mpz_t());if(h==1)return;}
    if(h>1)for(auto&c:p)mpz_divexact(c.get_mpz_t(),c.get_mpz_t(),h.get_mpz_t());
}
P negrem(P g,const P&f){
    assert(!f.empty()&&f.back()>0);
    while(g.size()>=f.size()){
        size_t d=g.size()-f.size();Z h,c=g.back(),l=f.back();
        mpz_gcd(h.get_mpz_t(),c.get_mpz_t(),l.get_mpz_t());c/=h;l/=h;
        for(auto&v:g)v*=l;
        for(size_t i=0;i<f.size();i++)g[i+d]-=c*f[i];
        primitive(g);
    }
    for(auto&v:g)v=-v;
    return g;
}
bool interlace(P f,P g){
    if(f.size()>g.size()||g.size()>f.size()+1||f.empty())return false;
    for(auto&v:f)if(v<=0)return false;for(auto&v:g)if(v<=0)return false;
    primitive(f);primitive(g);
    while(f.size()>1){P h=negrem(g,f);if(h.size()+1!=f.size()||h.back()<=0)return false;g=std::move(f);f=std::move(h);}
    return true;
}
M step(const M&f,const M&g,int n,bool local){
    M h(n/2+1,P(n/2+1));
    auto add=[&](int i,int d,const Z&v,unsigned long w){if(i>=0&&i<(int)h.size()&&d<(int)h[i].size()&&w&&v!=0)h[i][d]+=v*w;};
    for(int i=0;i<(int)f.size();i++)for(int d=0;d<(int)f[i].size();d++){
        add(i,d,f[i][d],i+1);add(i-1,d,f[i][d],i);
    }
    for(int i=0;i<(int)g.size();i++)for(int d=0;d<(int)g[i].size();d++){
        if(local){add(i-1,d+1,g[i][d],i*(i+1));add(i,d+1,g[i][d],(i+1)*(2*i+3));add(i+1,d+1,g[i][d],(i+2)*(i+2));}
        else{add(i-1,d+1,g[i][d],i*i);add(i,d+1,g[i][d],(i+1)*(2*i+1));add(i+1,d+1,g[i][d],(i+1)*(i+2));}
    }
    return h;
}
int main(int argc,char**argv){int N=argc>1?std::stoi(argv[1]):120;for(bool local:{false,true}){
    M g{{1}},f{{1}};for(int n=2;n<=N;n++){
        M h=step(f,g,n,local);assert(h[0].size()==(size_t)n/2+1);
        if(!interlace(f[0],h[0])){std::cerr<<"FAIL "<<local<<" "<<n<<"\n";return 1;}
        // Independent source-coefficient comparison through the first 25 orders.
        if(n<=25){std::vector<P>S(n+3,P(n+3));S[0][0]=1;for(int i=1;i<=n+2;i++)for(int j=1;j<=i;j++)S[i][j]=S[i-1][j-1]+j*S[i-1][j];
            P fact(n+3,1);for(int i=1;i<=n+2;i++)fact[i]=i*fact[i-1];
            P coef(n+1);for(int k=0;k<=n;k++){Z c=0;for(int j=0;j<=std::min(k,n-k);j++){Z w=fact[j+1]*(local?fact[j+1]:fact[j]);c+=w*S[k+1][j+1]*S[n-k+1][j+1];}coef[k]=c;}
            P expand(n+1);for(int d=0;d<=n/2;d++){Z b=1;for(int i=0;i<=n-2*d;i++){expand[d+i]+=b*h[0][d];if(i<n-2*d){b*=n-2*d-i;b/=i+1;}}}assert(coef==expand);
        }
        g=std::move(f);f=std::move(h);
        if(n%20==0)std::cout<<(local?'L':'H')<<" "<<n<<std::endl;
    }
    std::cout<<"PASS "<<(local?'L':'H')<<" all strict consecutive gamma interlacings N<= "<<N<<std::endl;
}}
