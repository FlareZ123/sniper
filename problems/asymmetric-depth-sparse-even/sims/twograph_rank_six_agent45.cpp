#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;using I=int64_t;using B=uint16_t;
constexpr int MAX=11;
int n;
int pc(B x){return __builtin_popcount((unsigned)x);}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Data {
    array<B,MAX> a{};
    array<array<uint8_t,MAX>,MAX> w{};
    array<U,MAX> sig{};
    U hash=0;
};
Data make(array<B,MAX>a){
    if(n<1||n>MAX)abort();
    Data d;d.a=a;B all=(B(1)<<n)-1;
    array<U,MAX>s{};
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
        int x=pc((a[i]^a[j])&all&~((B(1)<<i)|(B(1)<<j)));
        if(a[i]>>j&1)x=n-2-x;
        d.w[i][j]=d.w[j][i]=x;s[i]+=U(1)<<(4*x);s[j]+=U(1)<<(4*x);
    }
    for(int i=0;i<n;i++){
        array<U,MAX> q{};int k=0;
        for(int j=0;j<n;j++)if(i!=j)q[k++]=mix(s[j]^mix(d.w[i][j]+1));
        sort(q.begin(),q.begin()+k);
        U h=mix(s[i]);for(int j=0;j<k;j++)h=mix(h^q[j]);d.sig[i]=h;
    }
    auto q=d.sig;sort(q.begin(),q.begin()+n);U h=0;for(int i=0;i<n;i++)h=mix(h^q[i]);d.hash=h;
    return d;
}
int tri(const Data&d,int i,int j,int k){return ((d.a[i]>>j)^(d.a[i]>>k)^(d.a[j]>>k))&1;}
bool iso(const Data&a,const Data&b){
    array<B,MAX> opts{};array<int,MAX> order{},p{};
    for(int i=0;i<n;i++){
        for(int j=0;j<n;j++)if(a.sig[i]==b.sig[j])opts[i]|=B(1)<<j;
        if(!opts[i])return false;
        order[i]=i;
    }
    stable_sort(order.begin(),order.begin()+n,[&](int i,int j){return pc(opts[i])<pc(opts[j]);});
    auto dfs=[&](auto&&self,int k,B used)->bool{
        if(k==n)return true;
        int i=order[k];B can=opts[i]&~used;
        for(;can;can&=can-1){int j=__builtin_ctz((unsigned)can);bool ok=true;
            for(int t=0;t<k&&ok;t++)if(a.w[i][order[t]]!=b.w[j][p[t]])ok=false;
            for(int t=0;t<k&&ok;t++)for(int u=0;u<t;u++)if(tri(a,i,order[t],order[u])!=tri(b,j,p[t],p[u])){ok=false;break;}
            if(ok){p[k]=j;if(self(self,k+1,used|(B(1)<<j)))return true;}
        }return false;
    };
    return dfs(dfs,0,0);
}
struct Classes{
    vector<Data> reps;unordered_map<U,vector<int>> buckets;
    bool insert(array<B,MAX>a){
        Data d=make(a);auto &v=buckets[d.hash];
        for(int i:v)if(iso(d,reps[i]))return false;
        v.push_back(reps.size());reps.push_back(d);return true;
    }
};
using Mat=array<array<I,MAX>,MAX>;
Mat matrix(const array<B,MAX>&a,int k){Mat M{};for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(i!=j)M[i][j]=1-2*(int(a[i]>>j)&1);return M;}
Mat mul(const Mat&A,const Mat&B,int k){Mat M{};for(int i=0;i<k;i++)for(int t=0;t<k;t++)for(int j=0;j<k;j++)M[i][j]+=A[i][t]*B[t][j];return M;}
// Coefficients of adj(xI-M) from the exact Faddeev-LeVerrier recurrence.
pair<vector<I>,vector<Mat>> adj(const Mat&M,int k){
    vector<I> c{1};vector<Mat>A;Mat Iden{};for(int i=0;i<k;i++)Iden[i][i]=1;A.push_back(Iden);
    for(int j=1;j<=k;j++){
        Mat T=mul(M,A.back(),k);I tr=0;for(int i=0;i<k;i++)tr+=T[i][i];assert(tr%j==0);I z=-tr/j;c.push_back(z);
        if(j<k){for(int i=0;i<k;i++)T[i][i]+=z;A.push_back(T);}
    }return {c,A};
}
I choose(int a,int b){I r=1;for(int i=1;i<=b;i++)r=r*(a-i+1)/i;return r;}
bool psd(const vector<I>&p,int h){
    // Q(z)=prod(z-lambda_i^2), from (-1)^n p(x)p(-x).
    vector<I>q(n+1);for(int i=0;i<=n;i++)for(int j=0;j<=n;j++)if((i+j)%2==0)q[(i+j)/2]+=((j%2)?-1:1)*p[i]*p[j];
    for(int j=0;j<=n;j++){
        I z=0,pow=1;for(int i=j;i>=0;i--){z+=q[i]*choose(n-i,j-i)*pow;pow*=h;}
        if(z<0)return false;
    }return true;
}
I determinant_gram(const vector<I>&p,int h){
    // det(hI-U^2)=(-1)^n p(sqrt(h))*p(-sqrt(h)).
    I ev=0,od=0,pow=1;for(int j=n;j>=0;j-=2){ev+=p[j]*pow;if(j>=1)od+=p[j-1]*pow;pow*=h;}
    I v=ev*ev-h*od*od;return n%2?-v:v;
}
I isqrt(I v){if(v<0)return -1;I lo=0,hi=1;while(hi<=v/hi)hi*=2;while(hi-lo>1){I m=(hi+lo)/2;if(m<=v/m)lo=m;else hi=m;}return lo;}
vector<pair<int,int>> cubics(int h){
    vector<pair<int,int>>v;
    for(int l=1;l<h;l+=2)for(int t=2;27*I(t)*t<=4*I(l)*l*l;t+=2){
        if(3*h-2*l<=0||3*h*h-4*h*l+l*l<=0||I(h)*(h-l)*(h-l)<=I(t)*t)continue;
        if((I(l)*l*(h-l)*(h-l)+(3*h-4*l)*I(t)*t)%16||I(t)*t*(I(h)*(h-l)*(h-l)-I(t)*t)%64)continue;
        v.push_back({l,t});
    }return v;
}
bool cubic_divides(const vector<I>&p,int l,int t){
    // Reduce p modulo x^3-l*x-t using Horner (exact integer).
    I a=0,b=0,c=0;for(I z:p){I aa=z+c*t,bb=a+c*l,cc=b;a=aa;b=bb;c=cc;}return a==0&&b==0&&c==0;
}
array<B,MAX> extend(const Data&d,int bits){auto a=d.a;for(int i=1;i<n-1;i++)if(bits>>(i-1)&1){a[i]|=B(1)<<(n-1);a[n-1]|=B(1)<<i;}return a;}
U mask(const array<B,MAX>&a){U v=0;int k=0;for(int i=1;i<n;i++)for(int j=i+1;j<n;j++,k++)v|=U((a[i]>>j)&1)<<k;return v;}
int main(int argc,char**argv){
    if(argc!=3)return 2;
    int a=atoi(argv[1]),h=atoi(argv[2]);if(a<3||a>MAX||a%2!=1||h+1<2*a||h%4!=1)return 2;
    Classes old;n=1;old.insert({});
    for(n=2;n<a;n++){
        Classes next;for(const auto&d:old.reps)for(int bits=0;bits<(1<<(n-2));bits++)next.insert(extend(d,bits));
        old=move(next);cerr<<"classes "<<n<<" "<<old.reps.size()<<endl;
    }
    auto cs=cubics(h);cerr<<"cubic candidates "<<cs.size()<<endl;
    Classes result;uint64_t tried=0,polyok=0,psdok=0,detok=0;
    int k=a-1;assert(n==a);
    for(size_t id=0;id<old.reps.size();id++){
        auto &d=old.reps[id];auto [c,A]=adj(matrix(d.a,k),k);
        // All 2^(k-1) quadratic forms w^T A_j w, w_0=1.
        int count=1<<(k-1);vector<vector<I>>q(k,vector<I>(count));
        for(int j=0;j<k;j++){
            auto &v=q[j];for(int i=0;i<k;i++)v[0]+=A[j][i][i];
            // Fourier coefficients on sign cube, then exact Walsh transform.
            for(int i=0;i<k;i++)for(int t=i+1;t<k;t++){
                int m=(i?1<<(i-1):0)^(1<<(t-1));v[m]+=2*A[j][i][t];
            }
            for(int step=1;step<count;step*=2)for(int base=0;base<count;base+=2*step)for(int i=0;i<step;i++){
                I x=v[base+i],y=v[base+i+step];v[base+i]=x+y;v[base+i+step]=x-y;
            }
        }
        for(int bits=0;bits<count;bits++){
            tried++;vector<I>p(n+1);for(int j=0;j<=k;j++)p[j]=c[j];for(int j=0;j<k;j++)p[j+2]-=q[j][bits];
            bool good=false;for(auto [l,t]:cs)if(cubic_divides(p,l,t)){good=true;break;}if(!good)continue;polyok++;
            if(!psd(p,h))continue;
            psdok++;
            if(h+1==2*a){I v=determinant_gram(p,h),s=isqrt(v);if(s<0||s*s!=v||s% (I(1)<<(a-1)))continue;}
            detok++;
            auto aa=extend(d,bits);if(result.insert(aa)){
                cout<<mask(aa);for(I z:p)cout<<' '<<z;cout<<endl;
                // Independent direct polynomial replay for each emitted class.
                if(adj(matrix(aa,n),n).first!=p)abort();
            }
        }
        if(id%1000==0)cerr<<"progress "<<id<<'/'<<old.reps.size()<<" accepted="<<result.reps.size()<<endl;
    }
    cerr<<"PASS order="<<a<<" h="<<h<<" augmentations="<<tried<<" cubic="<<polyok<<" psd="<<psdok<<" gramdet="<<detok<<" classes="<<result.reps.size()<<endl;
}
