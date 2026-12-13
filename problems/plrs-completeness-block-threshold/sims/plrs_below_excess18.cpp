#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using I=long long; using U=unsigned long long; using W=__int128_t;
struct Stats {U nodes=0,leaves=0,terminals=0,capReject=0,residReject=0,early=0,complete=0,delayed=0;};
// All zero-based Brown gaps; e=sum nonterminal coefficients-(L-1).
struct Search {
    int m,e,ell,M; std::vector<I> c,b; Stats st;
    Search(int m_,int e_,int ell_):m(m_),e(e_),ell(ell_),M((ell+1)*(e-1)-1),c(m+1),b(m+1){c[1]=1;}
    void finish(I r, I total, I Tm) {
        if(total!=m+e)return; ++st.leaves;
        I nmax=2-e;for(int i=1;i<=m;++i)nmax+=c[i]*b[m+1-i];
        nmax=std::min(nmax,2*r-1); // strict root below 2
        for(I N=1;N<=nmax;++N){
            I s=N+e-2,delta=2*r-N;
            if(s<=0)continue; // nonnegative forcing makes every passing prefix complete
            bool cap=true;
            for(int j=0;j<=m;++j)if(N*b[j]>=(ell+1)*s){cap=false;break;}
            if(!cap){++st.capReject;continue;}
            // Necessary residual inequality at last tested position 2m.
            I Rsum=m+e+N+delta-1;
            if(W(delta)*(Tm-1)>W(std::max<I>(b[m],I(ell)*s))*Rsum){++st.residReject;continue;}
            ++st.terminals;
            std::vector<I> seq=b;
            // Each loop either hits a negative gap or a positive invariant
            // block trigger. With delta>0 the bounded nonnegative alternative
            // forever contradicts R B=V/(1-z)+delta*z^L*H/(1-z).
            for(int n=m+1;;++n){
                W x=W(N)*seq[n-m-1]-s;
                for(int i=1;i<=m;++i)x+=W(c[i])*seq[n-i];
                if(x<0){
                    if(n<=2*m)++st.early;
                    else{++st.delayed;std::cout<<"DELAYED e="<<e<<" L="<<m+1<<" F="<<n+1<<" N="<<N<<" c=";for(int i=1;i<=m;++i)std::cout<<c[i]<<",";std::cout<<N<<std::endl;}
                    break;
                }
                if(x>=W(ell)*s){++st.complete;break;}
                seq.push_back(I(x));
            }
        }
    }
    void rec(int j,I total,I r,I reflection,I Tj){
        ++st.nodes;
        if(j>m){finish(r,total,(Tj+b[m])/2);return;}
        I A=j-total;for(int i=1;i<j;++i)A+=c[i]*b[j-i];
        I lo=std::max<I>(0,A-M),hi=std::min({A,I(m+e)-total,2*r-1});
        if(j<ell)hi=std::min<I>(hi,0);else if(j==ell)lo=std::max<I>(lo,1);
        if(j==m){lo=std::max<I>(lo,m+e-total);hi=std::min<I>(hi,m+e-total);}
        for(I x=lo;x<=hi;++x){
            c[j]=x;b[j]=A-x;
            I ref=reflection;
            if(2*j==m)ref+=c[j]*b[j];
            else if(2*j>m)ref+=c[j]*b[m-j]+c[m-j]*b[j];
            if(ref>e+M)continue;
            // T_j=1+sum_{i<j} h_i. h_j=T_j-b_j.
            if(Tj<=b[j])continue;
            rec(j+1,total+x,2*r-x,ref,2*Tj-b[j]);
        }
    }
};
int max_m(int e,int ell){
    int M=(ell+1)*(e-1)-1,a=0;
    while(1+a*(a+1)/2<=M)++a;
    W initial=1+a*(a+1)/2-M;
    int m=a;
    for(;m<60;++m){
        W left=initial*(W(1)<<(m-a));
        W right=W(ell)*M*(M+1)*(m+e)*(m+e);
        if(left>right)break;
    }
    if(m==60)throw std::runtime_error("raise arithmetic bound");
    return m-1;
}
int main(int argc,char**argv){
    int e=argc>1?std::stoi(argv[1]):2;
    if(e<2||e>11)throw std::runtime_error("e out of range");
    int mlo=argc>2?std::stoi(argv[2]):2,mhi=argc>3?std::stoi(argv[3]):60;
    Stats total;
    for(int m=mlo;m<=mhi;++m){
        Stats sum;
        for(int ell=2;ell<=std::min(m,2*e+1);++ell){
            if((ell-1)*(ell-2)>=2*(ell+1)*(e-1)||m>max_m(e,ell))continue;
            Search s(m,e,ell);
            // c1=1, b0=b1=0, r1=1, T2=4.
            s.rec(2,1,1,0,4);
            auto z=s.st;
            sum.nodes+=z.nodes;sum.leaves+=z.leaves;sum.terminals+=z.terminals;sum.capReject+=z.capReject;sum.residReject+=z.residReject;sum.early+=z.early;sum.complete+=z.complete;sum.delayed+=z.delayed;
        }
        if(sum.nodes)std::cerr<<"m="<<m<<" nodes="<<sum.nodes<<" leaves="<<sum.leaves<<" terminals="<<sum.terminals<<" capReject="<<sum.capReject<<" residReject="<<sum.residReject<<" early="<<sum.early<<" complete="<<sum.complete<<" delayed="<<sum.delayed<<std::endl;
        total.nodes+=sum.nodes;total.leaves+=sum.leaves;total.terminals+=sum.terminals;total.capReject+=sum.capReject;total.residReject+=sum.residReject;total.early+=sum.early;total.complete+=sum.complete;total.delayed+=sum.delayed;
    }
    std::cout<<"SUMMARY e="<<e<<" nodes="<<total.nodes<<" leaves="<<total.leaves<<" terminals="<<total.terminals<<" capReject="<<total.capReject<<" residReject="<<total.residReject<<" early="<<total.early<<" complete="<<total.complete<<" delayed="<<total.delayed<<std::endl;
}
