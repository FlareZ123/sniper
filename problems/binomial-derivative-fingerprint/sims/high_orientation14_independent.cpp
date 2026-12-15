// Independent exact mathematical enumeration of the two finite high-reflected boxes.
// GMP integer bisection only; independent Eratosthenes prime-gap pruning.
#include <gmpxx.h>
#include <cassert>
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=long;
using Z=mpz_class;
Z rise(I a,I n){ assert(a>=1&&n>=0); Z r=1; for(I i=0;i<n;++i) r*=a+i; return r; }
I ceildiv(I a,I b){return (a+b-1)/b;}
template<class Sign> I root(I lo,I hi,Sign sign){
    if(lo>hi)return -1;
    I a=lo,b=hi+1;
    while(a<b){ I p=a+(b-a)/2; if(sign(p)>=0)b=p;else a=p+1; }
    return a<=hi&&sign(a)==0?a:-1;
}
const I MAXT=5000000;
array<I,154> first_end;
vector<bool> composite;
void init_sieve(){
    composite.assign(MAXT+1,false); composite[0]=composite[1]=true;
    for(I i=2;i*i<=MAXT;++i)if(!composite[i])for(I j=i*i;j<=MAXT;j+=i)composite[j]=true;
    first_end.fill(MAXT+1);
    I prev=2;
    for(I j=3;j<=MAXT;++j)if(!composite[j]){
        for(I len=1;len<j-prev&&len<=153;++len)first_end[len]=min(first_end[len],prev+len);
        prev=j;
    }
    for(I len=1;len<=MAXT-prev&&len<=153;++len)first_end[len]=min(first_end[len],prev+len);
}
bool impossible(I len,I endpoint){assert(len>=1&&len<=153&&endpoint<=MAXT);return first_end[len]>endpoint;}
I small=0,big=0,pruned=0,divskip=0,mag=0,signedhits=0;
vector<array<I,5>> hits;
void anchor(I M,I m,I g,I b){
    I k=2*b+m+M-1,l=k+g,s=b-1,r=s+M;
    assert(k-1-r-s==m&&s>=1&&s<r&&r<k&&g<k*M);
    ++mag;
    Z hk,hl;
    mpz_bin_uiui(hk.get_mpz_t(),k-1,r); hk*=k;
    mpz_bin_uiui(hl.get_mpz_t(),l-1,s); hl*=l;
    assert(hk==hl);
    cout<<"magnitude "<<M<<' '<<m<<' '<<g<<' '<<b<<'\n';
    if((g+M)%2)return;
    ++signedhits;
    I lo=k+1,hi=(l*(g+M)-1)/g-1;
    if(lo>hi)return;
    I q=root(lo,hi,[&](I q){
        I t=q-k;
        if(t<g){Z a=rise(l+1,M+t),c=rise(l+k+t+1,M)*rise(k+1,t);return cmp(a,c);}
        Z a=rise(q+1,g+M),c=rise(k+1,g)*rise(q+l+1,M);return cmp(a,c);
    });
    if(q<0)return;
    I x=l+q-s;
    Z a,c;
    mpz_bin_uiui(a.get_mpz_t(),x+r,k);mpz_bin_uiui(c.get_mpz_t(),x+s,l);
    assert(a==c&&a>0);
    hits.push_back({k,r,l,s,x});
    cout<<"POSITIVE "<<k<<' '<<r<<' '<<l<<' '<<s<<' '<<x<<endl;
}
int main(int argc,char**argv){
    init_sieve();
    I mode=argc>1?stol(argv[1]):0,from=argc>2?stol(argv[2]):1,to=argc>3?stol(argv[3]):(mode==1?153:85);
    if(mode==0||mode==1)for(I M=mode==0?1:from;M<=(mode==0?153:to);++M)for(I m=1;m<=min<I>(M,51);++m)for(I g=1;g<=m;++g){
        ++small;
        I lo=M+1,hi=min((4*m*M-1)/g,(4*m+3*g)*M/(2*g));
        if(lo>hi)continue;
        I k=2*hi+m+M-1,l=k+g,qhi=(l*(g+M)-1)/g-1;
        if(impossible(M,l+qhi+M)||impossible(m,hi+M+m+g-1)){++pruned;continue;}
        I b=root(lo,hi,[&](I b){Z a=rise(b,m)*rise(2*b+m+M,g),c=rise(b+M,m+g);return cmp(a,c);});
        if(b>=0)anchor(M,m,g,b);
    }
    cout<<"small done "<<small<<" pruned "<<pruned<<" mag "<<mag<<endl;
    if(mode==0||mode==2)for(I M=mode==0?1:from;M<=(mode==0?85:to);++M){
      for(I m=1;m<=M;++m)for(I b=2;b<4*M;++b){
        ++big;
        I k=2*b+m+M-1,lo=m+1,hi=k*M-1;
        if(lo>hi)continue;
        // Convex upper envelope of T on the positive g interval.
        auto upper=[&](I g){return 2*k+2*g+ceildiv(k*M,g)+2*M;};
        I ub=max(upper(lo),upper(hi));
        if(impossible(M,ub)){++pruned;continue;}
        Z a=rise(b+M,m+b),c=rise(b,m),target;
        if(!mpz_divisible_p(a.get_mpz_t(),c.get_mpz_t())){++divskip;continue;}
        mpz_divexact(target.get_mpz_t(),a.get_mpz_t(),c.get_mpz_t());
        I g=root(lo,hi,[&](I g){Z u=rise(b+m+M+g,b);return cmp(u,target);});
        if(g>=0)anchor(M,m,g,b);
      }
      if(M%10==0)cout<<"M "<<M<<" big "<<big<<" pruned "<<pruned<<" divskip "<<divskip<<" mag "<<mag<<endl;
    }
    cout<<"TOTAL small="<<small<<" large="<<big<<" prime_pruned="<<pruned<<" divisibility_pruned="<<divskip<<" magnitude="<<mag<<" signed="<<signedhits<<" positive="<<hits.size()<<endl;
    for(auto h:hits){for(auto x:h)cout<<x<<' ';cout<<'\n';}
}
