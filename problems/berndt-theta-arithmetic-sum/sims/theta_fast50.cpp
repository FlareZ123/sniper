// Independent exact integer floor sums for the original theta arithmetic sum.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
using I=__int128_t;
I fs(I n,I m,I a,I b=0){
    assert(n>=0 && m>0 && a>=0 && b>=0);
    I s=0;
    for(;;){
        s+=(a/m)*n*(n-1)/2+(b/m)*n;
        a%=m;b%=m;
        I y=a*n+b;
        if(y<m)return s;
        n=y/m;b=y%m;std::swap(a,m);
    }
}
I row(I h,I k){return 2*(fs(k,k,h+k)-2*fs(k,2*k,h+k))-(k-1);}
I theta(int64_t k){I s=0;for(int64_t h=1;h<k;h++)s+=row(h,k);return s;}
std::string str(I n){if(n==0)return "0";bool neg=n<0;if(neg)n=-n;std::string s;while(n){s=char('0'+n%10)+s;n/=10;}return neg?"-"+s:s;}
int main(int argc,char**argv){
    int N=argc>1?std::stoi(argv[1]):10000;
    int64_t firstodd=0,firsteven=0,negodd=0,negeven=0;
    for(int k=1;k<=N;k++){
        I s=theta(k);
        if(k%2==0 && s<0){if(!firsteven){firsteven=k;std::cout<<"first even: "<<k<<" "<<str(s)<<"\n";}negeven++;}
        if(k%2==1 && s<0){if(!firstodd){firstodd=k;std::cout<<"first odd: "<<k<<" "<<str(s)<<"\n";}negodd++;}
    }
    std::cout<<"N="<<N<<" odd negative="<<negodd<<" even negative="<<negeven<<" total="<<negodd+negeven<<"\n";
}
