#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using P=array<int,33>; using T=array<int,3>; using N=array<int,9>;
struct F { T t; P p; };
int power(int x,int a,int mod){long long r=1;while(a--){r=r*x%mod;}return r;}
void rootcheck(int w,int mod){long long a=0;for(int j=0;j<9;j++)a=(a+power(w,j,mod))%mod;assert(a==0&&power(w,9,mod)==1);}
// unsigned: t is the distribution of 22 or 21 labels; signed: t gives
// negative counts for the three labels in this residue class.
vector<F> make(int cls,int w,int mod,bool sg){
    vector<F> out;int n=cls==0?22:21;
    int amax=sg?(cls==0?8:7):n;
    for(int a=0;a<=amax;a++)for(int b=0;b<=(sg?7:n-a);b++)for(int c=(sg?0:n-a-b);c<=(sg?7:n-a-b);c++){
        T t={a,b,c};P p{};p[0]=1;int d=0;
        for(int j=0;j<3;j++){
            int u=power(w,cls+3*j,mod),cap=sg?((cls==0&&j==0)?8:7):t[j];
            for(int k=0;k<cap;k++){
                int val=sg&&k<t[j]?mod-u:u;++d;
                for(int s=d;s>0;s--)p[s]=(p[s]+1LL*p[s-1]*val)%mod;
            }
        }
        out.push_back({t,p});
    }return out;
}
P join(const P&a,const P&b,int mod){P p{};for(int i=0;i<=22;i++)for(int j=0;j<=21&&i+j<=32;j++)p[i+j]=(p[i+j]+1LL*a[i]*b[j])%mod;return p;}
int coeff(const P&a,const P&b,int mod){long long z=0;for(int j=0;j<=21;j++)z=(z+1LL*a[32-j]*b[j])%mod;return z;}
N labels(const T&a,const T&b,const T&c){N n{};for(int j=0;j<3;j++){n[3*j]=a[j];n[3*j+1]=b[j];n[3*j+2]=c[j];}return n;}
bool bad(const T&a,const T&b,const T&c){
    if(!((a[1]+a[2])&1))return false;
    int p=(b[0]+c[2])&1;
    if(((b[1]+c[1])&1)!=p||((b[2]+c[0])&1)!=p)return false;
    int s=0;for(int j=0;j<3;j++)s+=a[j]+b[j]+c[j];return s&1;
}
bool exact(const vector<int>&n){
    int q=n.size(),i=0;vector<vector<uint64_t>>d(33,vector<uint64_t>(q));d[0][0]=1;
    for(int j=0;j<q;j++)for(int k=0;k<n[j];k++){
        ++i;for(int s=min(i,32);s>=1;s--)for(int a=0;a<q;a++)d[s][(a+j)%q]+=d[s-1][a];
    }
    assert(i==64);for(int a=1;a<q;a++)if(d[32][a]!=d[32][0])return false;return true;
}
void census(bool sg){
    const int p=73,q=109,r=1000000009;rootcheck(2,p);rootcheck(16,q);rootcheck(358204639,r);
    auto a=make(0,2,p,sg),b=make(1,2,p,sg),c=make(2,2,p,sg);
    auto A=make(0,16,q,sg),B=make(1,16,q,sg),C=make(2,16,q,sg);
    auto aa=make(0,358204639,r,sg),bb=make(1,358204639,r,sg),cc=make(2,358204639,r,sg);
    uint64_t total=0,x=0,y=0,z=0,ok=0;
    for(size_t i=0;i<a.size();i++)for(size_t j=0;j<b.size();j++){
        P ab=join(a[i].p,b[j].p,p),AB=join(A[i].p,B[j].p,q),aabb=join(aa[i].p,bb[j].p,r);
        for(size_t k=0;k<c.size();k++){
            if(sg&&!bad(a[i].t,b[j].t,c[k].t))continue;total++;
            if(coeff(ab,c[k].p,p))continue;x++;if(coeff(AB,C[k].p,q))continue;y++;if(coeff(aabb,cc[k].p,r))continue;z++;
            auto n=labels(a[i].t,b[j].t,c[k].t);vector<int> counts;
            if(!sg)counts.assign(n.begin(),n.end());
            else {counts.resize(18);for(int h=0;h<9;h++){counts[h+9*(h&1)]=(h==0?8:7)-n[h];counts[h+9*(1-(h&1))]=n[h];}}
            if(!exact(counts))continue;ok++;
            if(!sg){auto nn=n;sort(nn.begin(),nn.end());assert((nn==N{7,7,7,7,7,7,7,7,8}));}
            else for(int l=0;l<9;l++)cout<<n[l]<<(l==8?'\n':' ');
        }
    }
    cerr<<(sg?"signed":"unsigned")<<": "<<total<<" "<<x<<" "<<y<<" "<<z<<" "<<ok<<"\n";
    if(sg)assert(total==9437184&&x==129036&&y==1360&&z==184&&ok==88);
    else assert(total==17666484&&x==241749&&y==2232&&z==3&&ok==3);
}
int main(){
    int n3=0;for(int a=0;a<=64;a++)for(int b=0;b<=64-a;b++){vector<int> n={a,b,64-a-b};if(exact(n)){sort(n.begin(),n.end());assert((n==vector<int>{21,21,22}));n3++;}}
    assert(n3==3);cerr<<"C3 profiles: "<<n3<<"\n";census(false);census(true);
}
