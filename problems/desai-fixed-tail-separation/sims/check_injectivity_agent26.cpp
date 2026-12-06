// Independent exact certificate for Desai two-moment injectivity.
// C++17 + Boost.Multiprecision. All comparisons are integer comparisons.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=boost::multiprecision::cpp_int;
using U=__uint128_t;
using T=array<int,3>;
const U scale=U(1)<<80;
uint64_t choose64[64][64];

// A(n,h)=2*integral_0^(1/2) x^h (1-x)^(n-h) dx.
// Here return 2^n F A(n,h), for a positive multiple F of (n+1)!.
// Integration by parts: (h+1) A(n,h)-(n-h) A(n,h+1)=2^-n.
vector<I> halfBeta(int n,const I& F){
    vector<I> a(n+1); a[0]=((I(1)<<(n+1))-1)*F/(n+1);
    for(int h=0;h<n;++h){
        I x=(h+1)*a[h]-F;
        assert(x>0 && x%(n-h)==0);
        a[h+1]=x/(n-h);
    }
    return a;
}
struct Moments {
    vector<I> a,b;
    Moments(int N){
        I F=1;for(int j=2;j<=N+3;++j)F*=j;
        a=halfBeta(N,F);
        auto b0=halfBeta(N+2,F);
        for(int h=0;h<=N;++h)b.push_back(b0[h+1]);
    }
    pair<I,vector<I>> det(int N,int L)const{
        I den=a[L]*b[L+1]-b[L]*a[L+1]; assert(den>0);
        vector<I> nums(N-2*L+1);
        for(int d=2;d<=N-2*L;++d){
            nums[d]=b[L+d]*a[L+1]-a[L+d]*b[L+1];assert(nums[d]>0);
        }
        return {den,nums};
    }
};
// Compute positive contribution by literal indexed proper subsets.
// Used only for tiny fallbacks and triples, so no overflow of mask size.
template<class X,class V> X score(const V& a,int L,const vector<X>& H,bool first){
    X result=0;assert(a.size()<31); unsigned all=(1u<<a.size())-1;
    for(unsigned mask=1;mask<all;++mask){
        int h=0,q=0;for(unsigned i=0;i<a.size();++i)if(mask>>i&1){h+=a[i];++q;}
        int d=h-L;
        if(d>=2 && ((d+q-1)&1)==(first?0:1)){
            assert(d<int(H.size()));result+=H[d];
        }
    }
    return result;
}
template<class V>bool disjoint(const V&a,const V&b){
    for(int x:a)for(int y:b)if(x==y)return false;
    return true;
}
// A triple's score splits into weights of its three lengths. Bound beta
// without enumerating beta triples, by maxima for each parity of a part.
I weight(int N,int L,const vector<I>& H,int l,bool first){
    I w=0; int d=l-L; if(d>=2 && (d&1)==(first?0:1))w+=H[d];
    int e=N-l-L; if(e>=2 && ((e+1)&1)==(first?0:1))w+=H[e];
    return w;
}
struct TripleCounts {uint64_t params=0,allMax=0,parityMax=0,aRows=0;};
void triples(TripleCounts& count){
    for(int N=10;N<=303;++N){
        Moments mom(N);
        for(int L=2;L<50 && 3*L+4<=N;++L){
            if(N>=6*L+10)continue;
            ++count.params;
            auto [den,H]=mom.det(N,L);
            I E=0,O=0;
            for(int l=L+1;l<=N-2*(L+1);++l){
                I w=weight(N,L,H,l,false);
                if(l%2)O=max(O,w);else E=max(E,w);
            }
            I crude=3*max(E,O),P;
            if(N%2)P=max(I(3*O),I(2*E+O));else P=max(I(3*E),I(E+2*O));
            bool crudeOK=true;
            for(int b=L;2*b<=N-L;++b){
                ++count.aRows;int c=N-L-b,m=1+(b==L)+(c==L);
                I left=m*den-score(T{L,b,c},L,H,true);
                assert(P<left);if(crude>=left)crudeOK=false;
            }
            if(crudeOK)++count.allMax;else ++count.parityMax;
        }
    }
    assert(count.params==3960);
}
U castU(const I& x){
    assert(x>=0 && x<(I(1)<<128));
    uint64_t lo=(x&((I(1)<<64)-1)).convert_to<uint64_t>();
    return (U((x>>64).convert_to<uint64_t>())<<64)|lo;
}
U ceilScaled(const I& num,const I& den){return castU(((num<<80)+den-1)/den);}
// Independent exact direct-binomial bound, no recursively rounded products.
vector<I> binoms(int n){
    vector<I> c(n+1);c[0]=1;for(int k=1;k<=n;++k)c[k]=c[k-1]*(n-k+1)/k;
    return c;
}
vector<U> prod(int N,int L,const vector<I>& c){
    int K=(N+1)/2-L,maxd=N-2*L;
    vector<U> H(maxd+1);I num=c[L]<<80;
    for(int d=2;d<=maxd;++d){
        const I& den=c[L+min(d,K)];
        H[d]=castU(((d-1)*num+den-1)/den);
    }
    return H;
}
// Compute parity suffix envelopes for two complement minima, L and L+1.
struct Envelope{
    vector<U> e[2];
    Envelope(const vector<U>& H){
        for(int x=0;x<2;++x){
            e[x]=H;if(x)e[x].back()=0;
            e[x].resize(H.size()+2);
            for(int d=int(H.size())-1;d>=0;--d)e[x][d]=max(e[x][d],e[x][d+2]);
        }
    }
    U get(int d,int parity,int tight)const{
        d=max(d,2);if((d&1)!=parity)++d;
        return d<int(e[tight].size())?e[tight][d]:0;
    }
};
void satAdd(U& s,U x,uint64_t m,U limit){
    if(m==0||x==0||s>=limit)return;
    if(x>(limit-s)/m)s=limit;else s+=x*m;
}
bool bound(int N,int L,const vector<U>& H){
    Envelope E(H);int R=N/L,bmax=N/(L+1);assert(R<=63);
    U b=0;
    // Proper subsets must leave a nonminimal complement of mass >=L+1.
    for(int q=1;q<bmax;++q)
        satAdd(b,E.get(q*(L+1)-L,q&1,1),choose64[bmax][q],U(R)*scale);
    for(int m=1;m<=R;++m){
        U limit=U(m)*scale,s=min(b,limit);
        int kmax=(N-m*L)/(L+1);
        for(int a=0;a<=m && s<limit;++a){
            // All-minimal subset; when a=m, a nonminimal complement
            // is mandatory, and therefore the tighter exponent cap applies.
            if(a>=2 && (a<m||kmax>0)){
                int d=(a-1)*L;
                if(d<int(H.size())-(a==m) && ((d+a-1)&1)==0)
                    satAdd(s,H[d],choose64[m][a],limit);
            }
            for(int b0=1;b0<=kmax && s<limit;++b0){
                if(a==m && b0==kmax)continue; // would be full, even with padding
                int q=a+b0,d=q*L+b0-L;
                uint64_t multiplicity=choose64[m][a]*choose64[kmax][b0];
                satAdd(s,E.get(d,(q-1)&1,a==m),multiplicity,limit);
            }
        }
        if(s>=limit)return false;
    }
    return true;
}
void parts(int N,int minpart,vector<int>& pre,vector<vector<int>>& out){
    if(N==0){out.push_back(pre);return;}
    for(int x=minpart;x<=N;++x){pre.push_back(x);parts(N-x,x,pre,out);pre.pop_back();}
}
uint64_t small(int N,int L,const I& den,const vector<I>& H){
    assert(N<=24);
    vector<vector<int>> aa,bb;vector<int> pre{L};parts(N-L,L,pre,aa);pre.clear();parts(N,L+1,pre,bb);
    uint64_t num=0;
    for(const auto& a:aa){
        I left=den*count(a.begin(),a.end(),L)-score(a,L,H,true);
        for(const auto& b:bb){
            if((a.size()&1)!=(b.size()&1)||max(a.size(),b.size())<4||!disjoint(a,b))continue;
            ++num;
            if(score(b,L,H,false)>=left){cerr<<"unresolved small "<<N<<' '<<L<<'\n';abort();}
        }
    }
    return num;
}
int main(){
    choose64[0][0]=1;
    for(int n=1;n<64;++n){choose64[n][0]=choose64[n][n]=1;for(int k=1;k<n;++k)choose64[n][k]=choose64[n-1][k-1]+choose64[n-1][k];}
    TripleCounts t;triples(t);
    cout<<"TRIPLE PASS params="<<t.params<<" all-global-max="<<t.allMax<<" A-rows="<<t.aRows<<" parity-only="<<t.parityMax<<" disjointness-probes=0"<<'\n'<<flush;
    uint64_t params=0,exact=0,smallp=0,pairs=0;
    for(int N=8;N<64*31;++N){
        auto c=binoms(N+1);
        for(int L=2;L<=31 && 4*L<=N;++L){
            if(N>=64*L)continue;
            ++params;
            if(bound(N,L,prod(N,L,c)))continue;
            ++exact;
            Moments M(N);auto [den,H]=M.det(N,L);
            vector<U> scaled(H.size());for(size_t d=2;d<H.size();++d)scaled[d]=ceilScaled(H[d],den);
            if(bound(N,L,scaled))continue;
            ++smallp;pairs+=small(N,L,den,H);
        }
    }
    assert(params==29700);
    cout<<"GENERAL PASS params="<<params<<" exact="<<exact<<" small="<<smallp<<" pairs="<<pairs<<'\n';
}
