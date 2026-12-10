// Exact deep Smith-nullity census of triangle-free cubic graph6 inputs.
// Usage: cubic_lift10 p modulus lambda n; modulus must be a power of p.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
using I=int64_t;
constexpr int N=62;
using Matrix=std::array<std::array<I,N>,N>;
I inv(I a,I m){
    I r=m,s=a,x=0,y=1;
    while(s){I q=r/s,t=r-q*s;r=s;s=t;t=x-q*y;x=y;y=t;}
    if(r!=1)throw std::runtime_error("nonunit pivot");
    return (x%m+m)%m;
}
int unit_eliminate(Matrix &a,int n,int k,I p,I m){
    for(;k<n;++k){
        int i=k,j=k;
        for(i=k;i<n;++i){for(j=k;j<n;++j)if(a[i][j]%p)break;if(j<n)break;}
        if(i==n)break;
        if(i!=k)std::swap(a[i],a[k]);
        if(j!=k)for(int l=k;l<n;++l)std::swap(a[l][j],a[l][k]);
        I z=inv(a[k][k],m);
        for(i=k+1;i<n;++i)if(a[i][k]){
            I q=a[i][k]*z%m;
            for(j=k+1;j<n;++j){I t=a[i][j]-q*a[k][j]%m;a[i][j]=t<0?t+m:t;}
            a[i][k]=0;
        }
    }
    return k;
}
int deep(Matrix a,int n,I p,I m){
    int k=0;
    for(;;){
        k=unit_eliminate(a,n,k,p,m);
        if(k==n||m==p)return n-k;
        m/=p;
        for(int i=k;i<n;++i)for(int j=k;j<n;++j){if(a[i][j]%p)throw std::runtime_error("nondivisible residual");a[i][j]/=p;}
    }
}
int main(int argc,char**argv){
    if(argc!=5)return 2;
    I p=std::stoll(argv[1]),m=std::stoll(argv[2]),lambda=std::stoll(argv[3]);int n=std::stoi(argv[4]);
    if(p<2||m<p||m>1000000000||lambda<0||lambda>=m||n<4||n>N)return 2;
    for(I q=2;q*q<=p;++q)if(p%q==0)return 2;
    I tmp=m;while(tmp%p==0)tmp/=p;if(tmp!=1)return 2;
    std::array<uint64_t,N+1> hist{},modp{};uint64_t total=0;
    std::string line;
    while(std::getline(std::cin,line)){
        if(line.empty()||line==">>graph6<<")continue;
        if(line.back()=='\r')line.pop_back();
        if(line.size()!=size_t(1+(n*(n-1)/2+5)/6)||line[0]-63!=n)throw std::runtime_error("bad graph6 size");
        Matrix a{};std::array<uint64_t,N> adj{};int b=0;
        for(int j=1;j<n;++j)for(int i=0;i<j;++i,++b){
            int v=line[1+b/6]-63;if(v<0||v>63)throw std::runtime_error("bad graph6 byte");
            if((v>>(5-b%6))&1){adj[i]|=uint64_t(1)<<j;adj[j]|=uint64_t(1)<<i;a[i][j]=a[j][i]=m-1;}
        }
        uint64_t seen=1,front=1;
        while(front){int i=__builtin_ctzll(front);front&=front-1;uint64_t z=adj[i]&~seen;seen|=z;front|=z;}
        if(seen!=((uint64_t(1)<<n)-1))throw std::runtime_error("not connected");
        for(int i=0;i<n;++i){
            if(__builtin_popcountll(adj[i])!=3)throw std::runtime_error("not cubic");
            for(uint64_t z=adj[i];z;z&=z-1)if(adj[i]&adj[__builtin_ctzll(z)])throw std::runtime_error("triangle");
            a[i][i]=lambda;
        }
        Matrix bmat=a;
        for(int i=0;i<n;++i)for(int j=0;j<n;++j)bmat[i][j]%=p;
        int k=n-unit_eliminate(bmat,n,0,p,p);++modp[k];
        int z=k?deep(a,n,p,m):0;
        if(z>k)throw std::runtime_error("Smith count increased");
        ++hist[z];++total;
    }
    std::cout<<"n="<<n<<" p="<<p<<" modulus="<<m<<" lambda="<<lambda<<" total="<<total<<"\n";
    for(int k=0;k<=n;++k)if(modp[k]||hist[k])std::cout<<"nullity="<<k<<" modp="<<modp[k]<<" deep="<<hist[k]<<"\n";
    return total?0:3;
}
