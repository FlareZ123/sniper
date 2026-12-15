// Exact ordered positive-difference patterns. Adapted from A101's cone engine.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <stdexcept>
#include <vector>
using U=uint32_t;using C=uint64_t;using Wide=__uint128_t;
constexpr int HMAX=24;
int h;
struct Ray {
    std::array<U,HMAX+1> p{}; U support=0;
    bool operator<(const Ray& r) const {return p<r.p;}
    bool operator==(const Ray& r) const {return p==r.p;}
};
using Cone=std::vector<Ray>;
using Map=std::map<Cone,C>;
static void addcount(C& a,C b){if(b>std::numeric_limits<C>::max()-a)throw std::overflow_error("pattern count");a+=b;}
static void support(Ray& r){r.support=0;for(int i=1;i<=h;i++)if(r.p[i]>r.p[i-1])r.support|=U(1)<<(i-1);}
static Ray combine(const Ray& r,C a,const Ray& s,C b){
    std::array<C,HMAX+1> z{};C g=0;
    for(int k=1;k<=h;k++){
        Wide t=Wide(a)*r.p[k]+Wide(b)*s.p[k];
        if(t>std::numeric_limits<C>::max())throw std::overflow_error("raw ray");
        z[k]=C(t);g=std::gcd(g,z[k]);
    }
    assert(g);Ray t;
    for(int k=1;k<=h;k++){C v=z[k]/g;if(v>std::numeric_limits<U>::max())throw std::overflow_error("primitive ray");t.p[k]=U(v);}
    support(t);return t;
}
static int cut(const Cone& r,int i,int j,int k,Cone& out){
    std::vector<std::pair<size_t,C>> pos,neg;
    for(size_t a=0;a<r.size();a++){
        auto& p=r[a].p;int64_t z=int64_t(p[i])-p[j]-p[k];
        if(z>0)pos.emplace_back(a,C(z));else if(z<0)neg.emplace_back(a,C(-z));
    }
    if(pos.empty()&&neg.empty())return 0;
    if(pos.empty()||neg.empty())return -1;
    for(auto& s:r){if(int64_t(s.p[i])-s.p[j]-s.p[k]==0)out.push_back(s);}
    for(auto [a,x]:pos)for(auto [b,y]:neg){C g=std::gcd(x,y);out.push_back(combine(r[a],y/g,r[b],x/g));}
    std::sort(out.begin(),out.end(),[](const Ray& x,const Ray& y){auto a=std::popcount(x.support),b=std::popcount(y.support);return a!=b?a<b:x<y;});
    size_t n=0;U u=0;
    for(size_t z=0;z<out.size();z++){
        U m=out[z].support;bool dominated=false;
        for(size_t l=0;l<n;l++)if((m&out[l].support)==out[l].support){dominated=true;break;}
        if(!dominated){u|=m;out[n++]=out[z];}
    }
    if(u!=(U(1)<<h)-1)return -1;
    out.resize(n);std::sort(out.begin(),out.end());return 1;
}
struct Edge{int i,j,a,b,lo,hi;};
using Bounds=std::array<std::array<unsigned char,HMAX+1>,HMAX+1>;
struct Domains { Bounds lo{},hi{},fixed{}; };
struct Search{
    Map result;C visits=0,patterns=0;std::array<C,HMAX+2> bysize{};
    std::vector<Edge> edges;std::vector<int> ids;int m;U mask;
    void dfs(const Cone& r,Domains dom){
        addcount(visits,1);
        std::array<C,HMAX+1> witness{};
        for(auto& ray:r)for(int j=1;j<=h;j++)witness[j]+=ray.p[j];
        for(int j=1;j<=h;j++)assert(witness[j]>witness[j-1]);
        auto &lo=dom.lo;auto &hi=dom.hi;auto &fixed=dom.fixed;
        U used=mask;int unresolved=0;
        for(auto e:edges){
            if(fixed[e.a][e.b]) {used|=U(1)<<(lo[e.a][e.b]-1);continue;}
            C d=witness[e.i]-witness[e.j];
            int k=int(std::lower_bound(witness.begin()+1,witness.begin()+h+1,d)-witness.begin());
            if(k<=h&&witness[k]==d){
                bool id=true;for(auto& ray:r)if(int64_t(ray.p[e.i])-ray.p[e.j]!=ray.p[k]){id=false;break;}
                if(id){if(k<lo[e.a][e.b]||k>hi[e.a][e.b])return;lo[e.a][e.b]=hi[e.a][e.b]=k;fixed[e.a][e.b]=1;used|=U(1)<<(k-1);continue;}
            }
            int L=lo[e.a][e.b],H=hi[e.a][e.b];int mn=H+1,mx=L-1;
            for(auto& ray:r){auto& p=ray.p;U d0=p[e.i]-p[e.j];
                int a=int(std::upper_bound(p.begin()+L,p.begin()+H+1,d0)-p.begin());
                int b=int(std::lower_bound(p.begin()+L,p.begin()+H+1,d0)-p.begin())-1;
                mn=std::min(mn,a);mx=std::max(mx,b);
            }
            mn=std::max(mn,L);mx=std::min(mx,H);if(mn>mx)return;
            lo[e.a][e.b]=mn;hi[e.a][e.b]=mx;unresolved++;
        }
        U missing=((U(1)<<h)-1)&~used;
        // Reflection A -> max(A)-A preserves all gaps in the ordered difference list.
        // Compare sorted selected indices lexicographically against reflected ones.
        auto mirror=[&](){int p=ids.size();for(int b=0;b<p-1;++b){int q=p-2-b,L=lo[p-1][q],H=hi[p-1][q],a=ids[b];if(H<a)return -1;if(L>a)return 1;if(L!=H)return 2;}return 0;};
        int mir=mirror();if(mir<0)return;
        if(!unresolved){assert(mir!=2);if(!missing){C mult=mir==1?2:1;addcount(patterns,mult);addcount(bysize[m],mult);addcount(result[r],mult);}return;}
        if(std::popcount(missing)>unresolved)return;
        int p=ids.size();bool change=true;
        while(change){change=false;
            for(int a=1;a<p;a++)for(int b=0;b<a;b++){
                int L=lo[a][b],H=hi[a][b];
                if(b+1<a)L=std::max(L,int(lo[a][b+1])+1);
                if(b)H=std::min(H,int(hi[a][b-1])-1);
                if(a>b+1)L=std::max(L,int(lo[a-1][b])+1);
                if(a+1<p)H=std::min(H,int(hi[a+1][b])-1);
                if(L>H)return;
                if(L!=lo[a][b]||H!=hi[a][b]){change=true;lo[a][b]=L;hi[a][b]=H;}
            }
        }
        if(mirror()<0)return;
        int best=-1,bestcount=h+1;U bestcand=0,uni=0,multi=0;
        std::array<int,HMAX+1> uniqueedge;uniqueedge.fill(-1);
        for(size_t t=0;t<edges.size();t++){
            auto e=edges[t];int L=lo[e.a][e.b],H=hi[e.a][e.b];
            if(fixed[e.a][e.b])continue;
            U c=((U(1)<<H)-1)^((U(1)<<(L-1))-1);int z=H-L+1;
            if(z<bestcount){best=int(t);bestcount=z;bestcand=c;}
            U f=c&missing&~uni;while(f){int k=std::countr_zero(f);f&=f-1;uniqueedge[k]=int(t);}
            multi|=uni&c;uni|=c;
        }
        if(missing&~uni)return;
        U forced=missing&~multi;
        if(forced){int k=std::countr_zero(forced);best=uniqueedge[k];bestcand=U(1)<<k;}
        assert(best>=0);auto e=edges[best];
        while(bestcand){int k=std::countr_zero(bestcand)+1;bestcand&=bestcand-1;
            Cone out;int z=cut(r,e.i,e.j,k,out);if(z<0)continue;assert(z==1);Domains child=dom;child.lo[e.a][e.b]=child.hi[e.a][e.b]=k;child.fixed[e.a][e.b]=1;dfs(out,child);
        }
    }
    void run(U mask0,const Cone& init){
        mask=mask0;ids.clear();edges.clear();for(int i=1;i<=h;i++)if(mask>>(i-1)&1)ids.push_back(i);
        m=ids.size()+1;if(m*(m-1)/2<h)return;
        int p=ids.size();for(int a=p-1;a>=0;a--)for(int b=0;b<a;b++)edges.push_back({ids[a],ids[b],a,b,a-b,std::min(ids[a]-1-b,h-p+a)});
        Domains dom;for(auto e:edges){dom.lo[e.a][e.b]=e.lo;dom.hi[e.a][e.b]=e.hi;}dfs(init,dom);
    }
};
int main(int argc,char**argv){
    if(argc!=3&&argc!=5){std::cerr<<"usage: patterns h output [first last]\n";return 2;}h=std::atoi(argv[1]);if(h<1||h>HMAX)return 2;
    U first=U(1)<<(h-1),last=U(1)<<h;if(argc==5){first=std::stoul(argv[3]);last=std::stoul(argv[4]);}assert(first>=(U(1)<<(h-1))&&last<=(U(1)<<h)&&first<last);
    Cone init;for(int j=1;j<=h;j++){Ray r;for(int k=j;k<=h;k++)r.p[k]=1;support(r);init.push_back(r);}std::sort(init.begin(),init.end());
    Search total;auto start=std::chrono::steady_clock::now();
    #pragma omp parallel
    {
        Search s;
        #pragma omp for schedule(dynamic,8)
        for(U mask=first;mask<last;mask++)s.run(mask,init);
        #pragma omp critical
        {
            addcount(total.visits,s.visits);addcount(total.patterns,s.patterns);
            for(int i=0;i<=h+1;i++)addcount(total.bysize[i],s.bysize[i]);
            for(auto& [r,c]:s.result)addcount(total.result[r],c);
        }
    }
    std::ofstream f(argv[2]);if(!f)return 3;
    size_t maxr=0;U maxw=0;C sum=0;
    for(auto& [r,c]:total.result){
        f<<c<<' '<<r.size();maxr=std::max(maxr,r.size());addcount(sum,c);
        for(auto& v:r){maxw=std::max(maxw,v.p[h]);for(int i=1;i<=h;i++)f<<' '<<v.p[i]-v.p[i-1];}f<<'\n';
    }
    assert(sum==total.patterns);if(!f)return 4;
    std::cerr<<"h "<<h<<" patterns "<<total.patterns<<" unique cones "<<total.result.size()<<" visits "<<total.visits<<" maxr "<<maxr<<" maxw "<<maxw<<" bysize";
    for(int i=2;i<=h+1;i++)if(total.bysize[i])std::cerr<<' '<<i<<':'<<total.bysize[i];
    std::cerr<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<'\n';
}
