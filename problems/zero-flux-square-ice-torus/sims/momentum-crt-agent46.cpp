#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using u64=uint64_t;
using u32=uint32_t;
using u128=__uint128_t;
using Mat=vector<u32>;
u64 modpow(u64 a,u64 b,u64 p){u64 z=1;for(;b;b>>=1,a=(u128)a*a%p)if(b&1)z=(u128)z*a%p;return z;}
bool prime(u64 p){if(p<2)return false;for(u64 d=2;d*d<=p;++d)if(p%d==0)return false;return true;}
vector<int> factors(int n){vector<int>f;for(int d=2;d*d<=n;++d)if(n%d==0){f.push_back(d);while(n%d==0)n/=d;}if(n>1)f.push_back(n);return f;}
u64 root(int order,u64 p){assert((p-1)%order==0);auto f=factors(order);for(u64 a=2;a<p;++a){u64 g=modpow(a,(p-1)/order,p);bool good=modpow(g,order,p)==1;for(int q:f)good&=modpow(g,order/q,p)!=1;if(good)return g;}throw runtime_error("no root");}

// Cyclic alternating transition: D+ is bottom-only, D- top-only.
// Return -2 for equal words (two rows), -1 for no row, or #positive horizontal edges.
int horizontal_count(int u,int v,int W){
    if(u==v)return -2;
    int plus=u&~v,minus=v&~u;
    int start=__builtin_ctz((unsigned)plus), prev=0,sign=1,length=0;
    for(int s=1;s<=W;++s){int i=(start+s)%W;int next=((plus>>i)&1)-((minus>>i)&1);if(!next)continue;
        if(next==sign)return -1;
        if(sign==1)length+=s-prev;
        prev=s;sign=next;
    }
    return length;
}
struct Ice {
    int W,H,pop,L,order,B,R=0;
    vector<int> masks,rep;
    vector<vector<int>> orbit;
    vector<int> idx;
    vector<vector<int>> len;
    vector<vector<int>> compatible;
    Ice(int w,int h,int p,bool full=false):W(w),H(h),pop(p),L(full?h+1:h/2+1),order(w*L),compatible(w){
        assert(W>=4&&W<=20&&H>=4&&H<=1000&&H%2==0&&pop>=0&&pop<=W);
        idx.assign(1<<W,-1);
        for(int x=0;x<(1<<W);++x)if(__builtin_popcount((unsigned)x)==pop){idx[x]=masks.size();masks.push_back(x);}
        B=masks.size();vector<char> seen(B);
        auto rot=[&](int x){return ((x<<1)&((1<<W)-1))|(x>>(W-1));};
        for(int a:masks)if(!seen[idx[a]]){
            rep.push_back(a);vector<int>o;int b=a;
            do{assert(idx[b]>=0&&!seen[idx[b]]);seen[idx[b]]=1;o.push_back(idx[b]);b=rot(b);}while(b!=a);
            assert(W%o.size()==0);orbit.push_back(o);
        }
        assert(accumulate(seen.begin(),seen.end(),0)==B);
        int K=rep.size();len.assign(K,vector<int>(B));
        for(int i=0;i<K;++i){int degree=0;for(int u=0;u<B;++u){int l=horizontal_count(masks[u],rep[i],W);len[i][u]=l;if(l==-2)degree+=2;else if(l>=0){assert(l<=W);++degree;}}R=max(R,degree);}
        int sum=0;for(int k=0;k<W;++k)for(int a=0;a<K;++a)if((k*(int)orbit[a].size())%W==0){compatible[k].push_back(a);++sum;}
        assert(sum==B);
    }
};
Mat mul(const Mat&a,const Mat&b,int d,u64 p){
    assert((u128)d*(p-1)*(p-1)<=numeric_limits<u64>::max());
    Mat bt(d*d),c(d*d);
    for(int i=0;i<d;++i)for(int j=0;j<d;++j)bt[j*d+i]=b[i*d+j];
    for(int i=0;i<d;++i)for(int j=0;j<d;++j){u64 z=0;const u32* x=&a[i*d];const u32*y=&bt[j*d];for(int k=0;k<d;++k)z+=(u64)x[k]*y[k];c[i*d+j]=z%p;}
    return c;
}
Mat power(Mat a,int exp,int d,u64 p){Mat out;for(;exp;exp>>=1){if(exp&1)out=out.empty()?a:mul(out,a,d,p);if(exp>1)a=mul(a,a,d,p);}return out;}
u64 trace_even(const Mat&a,int h,int d,u64 p){
    if(d==0)return 0;
    Mat b=power(a,h/2,d,p);u64 z=0;
    assert((u128)d*(p-1)*(p-1)<=numeric_limits<u64>::max());
    for(int i=0;i<d;++i){u64 s=0;for(int j=0;j<d;++j)s+=(u64)b[i*d+j]*b[j*d+i];z=(z+s%p)%p;}return z;
}
// Fourier eigenspace of rotation: v_{a,k}=sum_j omega^{-kj} e_{rot^j(a)}.
// In compatible orbits the coordinate at representative b is its basis coefficient.
u64 trace_twist(const Ice&I,u64 p,u64 gamma,int r){
    u64 w=modpow(gamma,I.L,p),q=modpow(gamma,r,p);
    vector<u64> qpow(I.W+1,1);for(int l=1;l<=I.W;++l)qpow[l]=qpow[l-1]*q%p;
    u64 total=0;
    for(int k=0;k<I.W;++k){
        // At vertical zero flux, mask complement conjugates T to its transpose.
        // The transpose pairs momentum k with -k, so these traces coincide.
        if(2*I.pop==I.W && 2*k>I.W)continue;
        int multiplicity=(2*I.pop==I.W && k>0 && 2*k<I.W)?2:1;
        auto& C=I.compatible[k];int d=C.size();if(!d)continue;
        u64 inv=modpow(w,(I.W-k)%I.W,p);vector<u64>phase(I.W,1);for(int j=1;j<I.W;++j)phase[j]=phase[j-1]*inv%p;
        Mat a(d*d);
        for(int i=0;i<d;++i)for(int j=0;j<d;++j){auto& orb=I.orbit[C[j]];u64 z=0;for(int s=0;s<(int)orb.size();++s){int l=I.len[C[i]][orb[s]];if(l==-1)continue;u64 weight=l==-2?(1+qpow[I.W])%p:qpow[l];z=(z+phase[s]*weight)%p;}a[i*d+j]=z;}
        total=(total+multiplicity*trace_even(a,I.H,d,p))%p;
    }
    return total;
}
u64 residue(const Ice&I,u64 p){
    u64 g=root(I.order,p),zeta=modpow(g,I.W,p),sum=0;
    // Reflection flips horizontal arrows, preserves vertical sector. In the central
    // sector normalized summands r and L-r are equal. Compute one of each pair.
    for(int r=0;r<=I.L/2;++r){u64 tr=trace_twist(I,p,g,r);u64 factor=modpow(zeta,(I.L-(r*(I.H/2))%I.L)%I.L,p);int mult=(r==0||2*r==I.L)?1:2;sum=(sum+mult*tr%p*factor)%p;}
    return sum*modpow(I.L,p-2,p)%p;
}
cpp_int count(int W,int H,int pop){
    Ice I(W,H,pop);
    cpp_int bound=I.B;for(int i=0;i<H;++i)bound*=I.R;
    cpp_int answer=0,modulus=1;
    u64 p=5000000; p+=(I.order+1-p%I.order)%I.order;
    cout<<"W="<<W<<" H="<<H<<" vertical positives="<<pop<<" profiles="<<I.B<<" orbits="<<I.rep.size()<<" maxdegree="<<I.R<<" filter="<<I.L<<" bound="<<bound<<" blocks=";for(auto&c:I.compatible)cout<<c.size()<<",";cout<<"\n";
    while(modulus<=bound){while(!prime(p))p+=I.order;assert(p<100000000&&p%I.order==1);u64 r=residue(I,p);u64 old=(answer%p).convert_to<u64>(),m=(modulus%p).convert_to<u64>();assert(m);u64 t=(r+p-old)%p*modpow(m,p-2,p)%p;answer+=modulus*t;modulus*=p;assert(answer>=0&&answer<modulus);cout<<"p="<<p<<" residue="<<r<<"\n";p+=I.order;}
    assert(answer<=bound);cout<<"CRT modulus="<<modulus<<" count="<<answer<<"\n";return answer;
}
vector<u64> residues_full(const Ice&I,u64 p){
    assert(I.L==I.H+1);u64 g=root(I.order,p),zeta=modpow(g,I.W,p);
    vector<u64> tr(I.L);for(int r=0;r<=I.L/2;++r){tr[r]=trace_twist(I,p,g,r);if(r&&2*r!=I.L)tr[I.L-r]=tr[r]*modpow(zeta,(I.L-(r*I.H)%I.L)%I.L,p)%p;}
    vector<u64> vals(I.L);u64 inv=modpow(I.L,p-2,p);
    for(int t=0;t<=I.H;++t){u64 z=0;for(int r=0;r<I.L;++r)z=(z+tr[r]*modpow(zeta,(I.L-(r*t)%I.L)%I.L,p))%p;vals[t]=z*inv%p;}
    return vals;
}
vector<cpp_int> count_full(int W,int H,int pop){
    Ice I(W,H,pop,true);cpp_int bound=I.B;for(int i=0;i<H;++i)bound*=I.R;
    vector<cpp_int> ans(H+1);cpp_int modulus=1;u64 p=5000000;p+=(I.order+1-p%I.order)%I.order;
    while(modulus<=bound){while(!prime(p))p+=I.order;assert(p<100000000);auto r=residues_full(I,p);u64 m=(modulus%p).convert_to<u64>();assert(m);u64 inv=modpow(m,p-2,p);for(int t=0;t<=H;++t){u64 old=(ans[t]%p).convert_to<u64>();ans[t]+=modulus*((r[t]+p-old)%p*inv%p);}modulus*=p;p+=I.order;}
    for(int t=0;t<=H;++t)assert(ans[t]>=0&&ans[t]<=bound&&ans[t]==ans[H-t]);
    assert(ans[0]==I.B); // all horizontal arrows negative, constant vertical words
    vector<cpp_int> coeff(H*pop+1);coeff[0]=1;for(int w=0;w<W;++w){vector<cpp_int> next(coeff.size());for(int i=0;i<(int)coeff.size();++i)for(int d=0;d<=H&&i+d<(int)coeff.size();++d)next[i+d]+=coeff[i];coeff.swap(next);}assert(ans[1]==H*coeff.back());
    cout<<"full W="<<W<<" H="<<H<<" p="<<pop<<" modulus="<<modulus<<"\n";for(int t=0;t<=H;++t)cout<<t<<" "<<ans[t]<<"\n";return ans;
}
int main(int argc,char**argv){if(argc==1){for(int n:{4,6,8,10,12})count(n,n,n/2);}else{int w=stoi(argv[1]);int h=argc>2?stoi(argv[2]):w;int pop=argc>3?stoi(argv[3]):w/2;if(argc>4&&string(argv[4])=="full")count_full(w,h,pop);else count(w,h,pop);}}
