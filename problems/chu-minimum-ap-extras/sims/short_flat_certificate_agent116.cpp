// Exact, exhaustive equality-flat verification for <=5 AP points and <=3 extras.
// No search bounds on numerical values of the extras; no SMT solver.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using I=std::int64_t;
using V=std::array<I,4>;
using VS=std::vector<V>;
V add(V a,const V&b){for(int i=0;i<4;++i)a[i]+=b[i];return a;}
V scale(I k,V a){for(I& x:a)x*=k;return a;}
V sub(V a,V b){return add(a,scale(-1,b));}
V unit(int i){V a{};a[i]=1;return a;}
I dot(const V&a,const V&b){I v=0;for(int i=0;i<4;++i)v+=a[i]*b[i];return v;}
V primitive(V a){I g=0;for(I x:a)g=std::gcd(g,x);if(!g)std::abort();for(I&x:a)x/=g;for(I x:a)if(x){if(x<0)a=scale(-1,a);break;}return a;}
I det(const std::array<V,3>& M,const std::array<int,3>& c,int r){
    if(r==0)return 1;
    if(r==1)return M[0][c[0]];
    if(r==2)return M[0][c[0]]*M[1][c[1]]-M[0][c[1]]*M[1][c[0]];
    const I a=M[0][c[0]],b=M[0][c[1]],z=M[0][c[2]],d=M[1][c[0]],e=M[1][c[1]],f=M[1][c[2]],g=M[2][c[0]],h=M[2][c[1]],i=M[2][c[2]];
    return a*(e*i-f*h)-b*(d*i-f*g)+z*(d*h-e*g);
}
// Construct a basis of the common kernel, with integer coordinates, using Cramer's rule.
// Return false only for dependent chosen rows.
bool kernel(const std::array<V,3>& rows,int r,int dim,VS& K){
    std::array<int,3> c{};I delta=0;int pivmask=0;
    for(int mask=0;mask<(1<<dim);++mask){
        int cnt=0;for(int i=0;i<dim;++i)if(mask&(1<<i)){if(cnt<3)c[cnt]=i;++cnt;}
        if(cnt!=r)continue;
        if((delta=det(rows,c,r))!=0){pivmask=mask;break;}
    }
    if(!delta)return false;
    K.clear();
    for(int j=0;j<dim;++j)if(!(pivmask&(1<<j))){
        V x{};x[j]=delta;
        for(int i=0;i<r;++i){auto cc=c;cc[i]=j;x[c[i]]=-det(rows,cc,r);}
        for(int i=0;i<r;++i)if(dot(rows[i],x))std::abort();
        K.push_back(x);
    }
    if(static_cast<int>(K.size())!=dim-r)std::abort();
    return true;
}
V restrict_form(const V& a,const VS& K){V w{};for(std::size_t i=0;i<K.size();++i)w[i]=dot(a,K[i]);return w;}
I cardinality(const VS& A,const VS& K){std::vector<V> w;w.reserve(A.size());for(const V& a:A)w.push_back(restrict_form(a,K));std::sort(w.begin(),w.end());return std::unique(w.begin(),w.end())-w.begin();}
struct Counts{I attempted=0,independent=0,admissible=0,balanced=0;};
void verify(const std::array<V,3>& rows,int r,int dim,const VS& S,const VS& D,const VS& forbidden,Counts& count){
    ++count.attempted;VS K;if(!kernel(rows,r,dim,K))return;++count.independent;
    for(const V& a:forbidden)if(restrict_form(a,K)==V{})return;
    ++count.admissible;I s=cardinality(S,K),d=cardinality(D,K);
    if(s>d){std::cerr<<"NEGATIVE equality flat rank "<<r<<" excess "<<s-d<<'\n';std::exit(1);}
    if(s==d)++count.balanced;
}
int main(){
    I total=0,valid=0;
    for(int n=0;n<=4;++n)for(int k=1;k<=3;++k){
        int dim=k+1;VS A;for(int i=0;i<=n;++i)A.push_back(scale(i,unit(0)));for(int i=1;i<=k;++i)A.push_back(unit(i));
        std::set<V> ss,dd,hh;VS forbidden={unit(0)};
        for(std::size_t i=0;i<A.size();++i)for(std::size_t j=0;j<A.size();++j){
            if(i<=j)ss.insert(add(A[i],A[j]));
            dd.insert(sub(A[i],A[j]));
            if(i<j)forbidden.push_back(sub(A[i],A[j]));
        }
        VS S(ss.begin(),ss.end()),D(dd.begin(),dd.end());
        for(const VS* F:{&S,&D})for(std::size_t i=0;i<F->size();++i)for(std::size_t j=0;j<i;++j)hh.insert(primitive(sub((*F)[i],(*F)[j])));
        VS H(hh.begin(),hh.end());for(const V& a:H)for(I c:a)if(std::abs(c)>8)std::abort();
        Counts c;std::array<V,3> rows{};
        verify(rows,0,dim,S,D,forbidden,c);
        for(std::size_t i=0;i<H.size();++i){rows[0]=H[i];verify(rows,1,dim,S,D,forbidden,c);if(k<2)continue;
            for(std::size_t j=i+1;j<H.size();++j){rows[1]=H[j];verify(rows,2,dim,S,D,forbidden,c);if(k<3)continue;
                for(std::size_t l=j+1;l<H.size();++l){rows[2]=H[l];verify(rows,3,dim,S,D,forbidden,c);}
            }
        }
        I expected=1,choose=1;for(int r=1;r<=k;++r){choose=choose*(I(H.size())-r+1)/r;expected+=choose;}
        if(c.attempted!=expected||c.admissible==0)std::abort();
        std::cout<<"n="<<n<<" extras="<<k<<" planes="<<H.size()<<" tuples="<<c.attempted<<" independent="<<c.independent<<" admissible="<<c.admissible<<" balanced="<<c.balanced<<'\n';
        total+=c.attempted;valid+=c.admissible;
    }
    std::cout<<"PASS 15 short cases; "<<total<<" plane subsets; "<<valid<<" admissible flats (with multiplicity)\n";
}
