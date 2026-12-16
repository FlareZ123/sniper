// A13: all-length below-root-two delayed failure search, with cumulative-gap
// mass bound and monotone terminal residual / exact affine-prefix interval.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using I=int64_t;using U=uint64_t;using W=__int128_t;
struct Stats{U nodes=0,leaves=0,intervals=0,terminals=0,complete=0,delayed=0,early=0;};
void merge(Stats&a,const Stats&b){a.nodes+=b.nodes;a.leaves+=b.leaves;a.intervals+=b.intervals;a.terminals+=b.terminals;a.complete+=b.complete;a.delayed+=b.delayed;a.early+=b.early;}
I choose3(I x){return x*(x-1)*(x-2)/6;}
// a=min j with T_j>=1+j(j+1)/2>m; mass<=2m implies
// T_m >= 2^(m-a)*(1+a(a+1)/2-m).
bool globalBound(int m,I e,int ell){
    if(m<2||ell<2||ell>m)return false;
    if(choose3(ell)>m+ell-1)return false; // prefix surplus P_(ell-1)<m
    if(ell>=4&&choose3(ell)>=m+4)return false; // integrated cube-root certificate
    I a=0;while(1+a*(a+1)/2<=m)++a;
    I M=std::min<I>((ell+1)*(e-1)-1,2*m),s=M*(m+e);
    I a0=0;while(1+a0*(a0+1)/2<=M)++a0;
    if(m>=a0 && (W(1)<<(m-a0))*(1+a0*(a0+1)/2-M)>W(ell)*M*(M+1)*(m+e)*(m+e))return false;
    W lower=(W(1)<<(m-a))*(1+a*(a+1)/2-m)-1;
    W upper=W(std::max<I>(M,ell*s))*(m+e+s);
    return lower<=upper;
}
struct Search{
    int m,L,ell;I e,M;W maxTm;std::vector<I> c,b;Stats st;
    Search(int m_,I e_,int ell_):m(m_),L(m+1),ell(ell_),e(e_),M(std::min<I>((ell+1)*(e-1)-1,2*m)),c(m+1),b(m+1){c[1]=1;maxTm=W(ell)*M*(M+1)*(m+e)*(m+e)+1;}
    // clip a positive terminal range by an affine nonnegativity inequality
    bool clip(W X,W Y,I&lo,I&hi){
        if(Y==0)return X>=0;
        if(Y<0){if(X<0)return false;W q=X/(-Y);if(q<lo)return false;if(q<hi)hi=I(q);}
        else if(X<0){W q=(-X+Y-1)/Y;if(q>hi)return false;if(q>lo)lo=I(q);}
        return lo<=hi;
    }
    void finish(I r,I total,I Tm,I bmax){
        if(total!=m+e)return;++st.leaves;
        I lo=1,hi=2*r-1;I a=ell+1;
        // N*bmax < (ell+1)*(N+e-2), necessary before any failure.
        if(bmax>a){W q=W(a)*(e-2)-1;if(q<0)return;hi=std::min<I>(hi,I(q/(bmax-a)));}
        else if(bmax==a&&e==2)return;
        if(lo>hi)return;
        I Rsum=m+e+2*r-1;
        auto residual=[&](I N){return W(2*r-N)*(Tm-1)<=W(std::max<I>(b[m],I(ell)*(N+e-2)))*Rsum;};
        if(!residual(hi))return;
        while(lo<hi){I mid=lo+(hi-lo)/2;if(residual(mid))hi=mid;else lo=mid+1;}
        // Restore upper endpoint after binary search.
        hi=2*r-1;if(bmax>a)hi=std::min<I>(hi,I((W(a)*(e-2)-1)/(bmax-a)));
        if(lo>hi)return;
        // For L<=n<2L the terminal term accesses only fixed initial b.
        // Hence b_n=X_n+N*Y_n; test every prefix inequality simultaneously.
        std::vector<W> X(2*m+1),Y(2*m+1);
        for(int i=0;i<=m;++i)X[i]=b[i];
        for(int n=L;n<=2*m;++n){
            X[n]=2-e;Y[n]=b[n-L]-1;
            for(int i=1;i<=m;++i){X[n]+=W(c[i])*X[n-i];Y[n]+=W(c[i])*Y[n-i];}
            if(!clip(X[n],Y[n],lo,hi))return;
        }
        ++st.intervals;
        for(I N=lo;N<=hi;++N){
            I s=N+e-2,delta=2*r-N;if(s<=0)continue;++st.terminals;
            std::vector<I> seq=b;bool complete=false;
            for(int n=L;n<=2*m;++n){W x=X[n]+W(N)*Y[n];if(x<0)throw std::runtime_error("affine interval");if(x>=W(ell)*s){++st.complete;complete=true;break;}seq.push_back(I(x));}
            if(complete)continue;
            // h_(n+ell)>=2*h_n, including startup; if no invariant trigger,
            // dyadic residual bounds n by L+O(ell log(ell*s*Rsum/delta)).
            for(int n=2*m+1;;++n){
                W x=W(N)*seq[n-L]-s;for(int i=1;i<=m;++i)x+=W(c[i])*seq[n-i];
                if(x<0){++st.delayed;std::cout<<"DELAYED e="<<e<<" L="<<L<<" F="<<n+1<<" N="<<N<<" c=";for(int i=1;i<=m;++i)std::cout<<c[i]<<",";std::cout<<N<<std::endl;break;}
                if(x>=W(ell)*s){++st.complete;break;}
                if(n>1000000||x>std::numeric_limits<I>::max())throw std::runtime_error("unexpected tail bound");seq.push_back(I(x));
            }
        }
    }
    void rec(int j,I total,I r,I reflection,I Tj,I mass,I bmax){
        ++st.nodes;
        if(j>m){finish(r,total,(Tj+b[m])/2,bmax);return;}
        if(W(m+e-total)>(W(r)<<(m-j+1))-1)return;
        // Largest possible discount to T_m allocates all remaining gap mass
        // to the earliest indices (per-index cap M). This gives a lower bound.
        W lowT=W(Tj)<<(m-j);I budget=2*m-mass;
        for(int i=j;i<m&&budget>0;++i){I x=std::min(M,budget);budget-=x;lowT-=W(x)<<(m-i-1);}
        if(lowT>maxTm)return;
        I A=j-total;for(int i=1;i<j;++i)A+=c[i]*b[j-i];
        I lo=std::max({I(0),A-M,A-(m+j-mass)}),hi=std::min({A,I(m+e)-total,2*r-1});
        if(j<ell)hi=std::min<I>(hi,0);else if(j==ell)lo=std::max<I>(lo,1);
        if(j==m){lo=std::max<I>(lo,m+e-total);hi=std::min<I>(hi,m+e-total);}
        for(I x=lo;x<=hi;++x){
            c[j]=x;b[j]=A-x;I newmass=mass+b[j];
            I ref=reflection;if(2*j==m)ref+=c[j]*b[j];else if(2*j>m)ref+=c[j]*b[m-j]+c[m-j]*b[j];
            if(ref>e+M||(j<m&&ref>e+2*m-newmass)||Tj<=b[j])continue;
            rec(j+1,total+x,2*r-x,ref,2*Tj-b[j],newmass,std::max(bmax,b[j]));
        }
    }
};
int main(int argc,char**argv){
    I e=argc>1?std::stoll(argv[1]):2;if(e<2||e>1000)throw std::runtime_error("e out of range");
    // For m>=72, a<=m/4 and log2(7*m^5)<=m/2; hence the
    // necessary inequality implies m<=8 log2(e+1). For e<=1000
    // scan through max(71,8*ceil(log2(e+1))), rejecting by globalBound.
    I lg=0;while((I(1)<<lg)<e+1)++lg;int bound=std::max<I>(71,8*lg);
    int mlo=argc>2?std::stoi(argv[2]):2,mhi=argc>3?std::stoi(argv[3]):bound;
    Stats total;
    for(int m=mlo;m<=std::min(mhi,bound);++m){Stats sum;for(int ell=2;ell<=m;++ell){if(!globalBound(m,e,ell))continue;if(m>58)throw std::runtime_error("raise exact arithmetic range");
        Search s(m,e,ell);s.rec(2,1,1,0,4,0,0);merge(sum,s.st);}
        if(sum.nodes)std::cerr<<"m="<<m<<" nodes="<<sum.nodes<<" leaves="<<sum.leaves<<" intervals="<<sum.intervals<<" terminals="<<sum.terminals<<" complete="<<sum.complete<<" delayed="<<sum.delayed<<std::endl;merge(total,sum);
    }
    std::cout<<"SUMMARY e="<<e<<" nodes="<<total.nodes<<" leaves="<<total.leaves<<" intervals="<<total.intervals<<" terminals="<<total.terminals<<" complete="<<total.complete<<" delayed="<<total.delayed<<std::endl;
}
