// Independent, solver-free exact verification of AP + up to three extras.
// Build: c++ -std=c++17 -O3 -Wall -Wextra -pedantic vertex_certificate_agent116.cpp -o check
// Run: ./check (all 53 residue representatives, 1-3 extras, no coordinate/length cutoff).
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using I = std::int64_t;
using V = std::array<I,5>; // coordinates (unit, n, t0, t1, t2)
using F = std::vector<int>; // fractional residues in units of 1/48
struct Interval { int r; V l,u; };
using Family=std::vector<Interval>;
V add(V a,const V& b){for(int i=0;i<5;++i)a[i]+=b[i];return a;}
V scale(I k,V a){for(I& x:a)x*=k;return a;}
V sub(V a,V b){return add(a,scale(-1,b));}
V basis(int i){V a{};a[i]=1;return a;}
I dot(const V& a,const V& b){I s=0;for(int i=0;i<5;++i)s+=a[i]*b[i];return s;}
const V one=basis(0),n=basis(1);
const std::array<V,3> t={basis(2),basis(3),basis(4)};
void interval(Family& A,int f,V l,V w){
    int r=(f%48+48)%48;
    l=add(l,scale((f-r)/48,one));
    A.push_back({r,l,add(l,w)});
}
std::pair<Family,Family> families(const F& f){
    Family S,D;V z{};
    interval(S,0,z,add(scale(2,n),one));
    interval(D,0,scale(-1,n),add(scale(2,n),one));
    for(int i=0;i<static_cast<int>(f.size());++i){
        interval(S,f[i],t[i],add(n,one));
        interval(D,f[i],sub(t[i],n),add(n,one));
        interval(D,-f[i],scale(-1,t[i]),add(n,one));
    }
    for(int i=0;i<static_cast<int>(f.size());++i)for(int j=i;j<static_cast<int>(f.size());++j){
        interval(S,f[i]+f[j],add(t[i],t[j]),one);
        if(i!=j){
            interval(D,f[i]-f[j],sub(t[i],t[j]),one);
            interval(D,f[j]-f[i],sub(t[j],t[i]),one);
        }
    }
    return {S,D};
}
void plane(std::set<V>& H,V v){
    if(v[1]==0&&v[2]==0&&v[3]==0&&v[4]==0)return;
    I g=0;for(I a:v)g=std::gcd(g,a);
    for(I& a:v)a/=g;
    for(I a:v)if(a!=0){if(a<0)v=scale(-1,v);break;}
    H.insert(v);
}
std::vector<V> planes(const F& f,const Family& S,const Family& D){
    std::set<V> H;
    plane(H,sub(n,scale(5,one)));
    for(int i=0;i<3;++i){
        plane(H,t[i]); // split orthants, ensuring no cell contains a line
        if(i>=static_cast<int>(f.size()))continue;
        if(f[i]==0){plane(H,add(t[i],one));plane(H,sub(sub(t[i],n),one));}
        for(int j=0;j<i;++j)if(f[i]==f[j])plane(H,sub(sub(t[i],t[j]),one));
    }
    for(const Family* A:{&S,&D}){
        for(std::size_t i=0;i<A->size();++i)for(std::size_t j=0;j<=i;++j){
            const auto& a=(*A)[i];const auto& b=(*A)[j];if(a.r!=b.r)continue;
            for(const V* x:{&a.l,&a.u})for(const V* y:{&b.l,&b.u})plane(H,sub(*x,*y));
        }
    }
    return {H.begin(),H.end()};
}
// Signed 4 x 4 minors of the 4 x 5 matrix give its null vector.
I det3(I a,I b,I c,I d,I e,I f,I g,I h,I i){
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);
}
I minor4(const V& a,const V& b,const V& c,const V& d,int k){
    int cols[4],m=0;for(int i=0;i<5;++i)if(i!=k)cols[m++]=i;
    I s=0;
    for(int j=0;j<4;++j){
        int q[3],w=0;for(int i=0;i<4;++i)if(i!=j)q[w++]=cols[i];
        I z=det3(a[q[0]],a[q[1]],a[q[2]],b[q[0]],b[q[1]],b[q[2]],c[q[0]],c[q[1]],c[q[2]]);
        s+=(j%2==0?-1:1)*d[cols[j]]*z;
    }
    return s;
}
bool vertex(const V& a,const V& b,const V& c,const V& d,V& p){
    p[0]=minor4(a,b,c,d,0);if(p[0]==0)return false;
    for(int i=1;i<5;++i)p[i]=(i%2?-1:1)*minor4(a,b,c,d,i);
    if(p[0]<0)p=scale(-1,p);
    if(dot(a,p)||dot(b,p)||dot(c,p)||dot(d,p))std::abort();
    return true;
}
bool allowed(const F& f,const V& p){
    const I u=p[0],N=p[1];
    if(u<=0||N<5*u)return false;
    for(int i=0;i<3;++i){
        if(i>=static_cast<int>(f.size())){if(p[i+2]!=0)return false;continue;}
        if(f[i]==0&&p[i+2]>-u&&p[i+2]<N+u)return false;
        for(int j=0;j<i;++j)if(f[i]==f[j]&&p[i+2]<p[j+2]+u)return false;
    }
    return true;
}
I length(const Family& A,const V& p){
    std::array<std::tuple<int,I,I>,13> x;int k=0;
    for(const auto& a:A){I l=dot(a.l,p),u=dot(a.u,p);if(l>u||k>=13)std::abort();x[k++]={a.r,l,u};}
    std::sort(x.begin(),x.begin()+k);
    I ans=0,end=0;int prev=-1;
    for(int i=0;i<k;++i){auto [r,l,u]=x[i];if(r!=prev){ans+=u-l;end=u;prev=r;}else{ans+=std::max(I(0),u-std::max(l,end));end=std::max(end,u);}}
    return ans;
}
std::vector<F> reps(){
    std::vector<F> f={{0,0,0},{0,0,24},{0,24,24},{24,24,24}};
    for(int r:{3,6,7,8,10,12,14,16,17,18,21}){
        f.push_back({r,48-r,0});f.push_back({r,48-r,24});f.push_back({r,r,48-r});
    }
    f.push_back({0});f.push_back({24});f.push_back({0,0});f.push_back({0,24});f.push_back({24,24});
    for(int r:{3,6,7,8,10,12,14,16,17,18,21})f.push_back({r,48-r});
    return f;
}
int main(int argc,char** argv){
    const auto fs=reps();I tested=0,total=0,total_good=0;
    for(std::size_t case_id=0;case_id<fs.size();++case_id){
        if(argc>1&&std::stoi(argv[1])!=static_cast<int>(case_id))continue;
        const F f=fs[case_id];auto [S,D]=families(f);auto H=planes(f,S,D);const int m=static_cast<int>(H.size());
        // Every minor is bounded by 4! * 5^4; dot products are far below int64 limits.
        for(auto* A:{&S,&D})for(const auto& a:*A)for(const auto* v:{&a.l,&a.u})for(I c:*v)if(std::abs(c)>5)std::abort();
        for(const auto& a:H)for(I c:a)if(std::abs(c)>5)std::abort();
        I count=0,finite=0,good=0,balanced=0;V p;
        for(int i=0;i<m;++i)for(int j=i+1;j<m;++j)for(int k=j+1;k<m;++k)for(int l=k+1;l<m;++l){
            ++count;if(!vertex(H[i],H[j],H[k],H[l],p))continue;++finite;if(!allowed(f,p))continue;++good;
            I s=length(S,p),d=length(D,p);
            if(d<s){std::cerr<<"NEGATIVE case "<<case_id<<" p=";for(I v:p)std::cerr<<v<<',';std::cerr<<" D-S="<<d-s<<'\n';return 1;}
            if(d==s)++balanced;
        }
        if(good==0||count!=I(m)*(m-1)*(m-2)*(m-3)/24)std::abort();
        std::cout<<"case "<<case_id<<" residues ";for(int r:f)std::cout<<r<<',';
        std::cout<<" planes "<<m<<" tuples "<<count<<" finite "<<finite<<" admissible "<<good<<" balanced "<<balanced<<'\n'<<std::flush;
        ++tested;total+=count;total_good+=good;
    }
    std::cout<<"PASS "<<tested<<" cases; "<<total<<" plane quadruples; "<<total_good<<" admissible vertices (with multiplicity)\n";
    if(argc==1&&tested!=53)return 2;
    if(argc>1&&tested!=1)return 2;
}
