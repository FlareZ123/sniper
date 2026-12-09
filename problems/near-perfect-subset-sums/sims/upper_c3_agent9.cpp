#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <utility>
using namespace std;
using I=int64_t;
I powmod(I a,I e,I p){I b=1;for(;e;e>>=1,a=a*a%p)if(e&1)b=b*a%p;return b;}
struct Field{
    I p,w,w2; vector<I> inv;
    Field(I prime,int r):p(prime),inv(r+1){
        for(I i=2;i*i<=p;++i)assert(p%i);
        assert((p-1)%3==0);w=1;
        for(I a=2;w==1;++a)w=powmod(a,(p-1)/3,p);
        w2=w*w%p; assert(w!=1 && (1+w+w2)%p==0);
        for(int k=1;k<=r;++k)inv[k]=powmod(k,p-2,p);
    }
    bool vanishes(int m,int r,int a,int b,int c)const{
        I S1=(a+b*w+c*w2)%p, S2=(a+b*w2+c*w)%p;
        I f0=1,f1=0,f2=0;
        for(int k=1;k<=r;++k){
            I v=(S1*f0-S2*f1+(m-k+3)*f2)%p;
            if(v<0)v+=p;
            v=v*inv[k]%p;
            f2=f1;f1=f0;f0=v;
        }
        return f0==0;
    }
};
int main(){
    const array<pair<int,int>,5> cases={{{2520,43},{1716,47},{3432,64},{4032,64},{3927,68}}};
    for(auto [m,r]:cases){
        assert(m%3==0 && r%3!=0);
        Field f(1000000009, r),g(1000000033,r);
        I total=0,one=0,two=0;
        for(int a=0;a<=m/3;++a)for(int b=a;b<=(m-a)/2;++b){
            int c=m-a-b; ++total;
            if(!f.vanishes(m,r,a,b,c))continue;
            ++one;
            if(!g.vanishes(m,r,a,b,c))continue;
            ++two;
            cout<<"candidate "<<m<<" "<<r<<" "<<a<<" "<<b<<" "<<c<<"\n";
            assert(a==b && b==c);
        }
        assert(two==1);
        cout<<"counts "<<m<<" "<<r<<" "<<total<<" "<<one<<" "<<two<<endl;
    }
}
