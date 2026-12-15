// Agent 51: exact scalar 3-short-bad support and d=2 histograms.
#define main previous_histogram_main
#include "quotient17-histogram-agent51.cpp"
#undef main
#include <cstdint>
using Row=array<int,17>;
struct Basis{
    array<Row,16> b{};
    bool add(Row a){
        for(int i=0;i<16;++i){
            if(!a[i])continue;
            if(b[i][i]){
                int f=a[i];
                for(int j=i;j<17;++j)a[j]=(a[j]+17*17-f*b[i][j])%17;
            }else{
                int inv=1;while(a[i]*inv%17!=1)++inv;
                for(int j=i;j<17;++j)a[j]=a[j]*inv%17;
                b[i]=a;return true;
            }
        }
        return a[16]==0;
    }
};
struct Eq{unsigned mask;Row row;};
Eq equation(vector<int> a){
    Eq e{};int sum=0;
    for(int x:a){e.mask|=1u<<(x-1);++e.row[x-1];sum+=x;}
    assert(sum%17==0);e.row[16]=(17-sum/17)%17;
    return e;
}
bool scalar(){
    vector<Eq> distinct;
    for(int a=1;a<17;++a)for(int b=a+1;b<17;++b){
        if((a+b)%17==0)distinct.push_back(equation({a,b}));
        for(int c=b+1;c<17;++c)
            if((a+b+c)%17==0)distinct.push_back(equation({a,b,c}));
    }
    assert(distinct.size()==40);
    array<Eq,16> repeat{};
    for(int a=1;a<17;++a)repeat[a-1]=equation({a,a,17-(2*a%17)});
    array<long long,17> count{};
    long long repeated_tests=0;
    for(unsigned mask=1;mask<(1u<<16);++mask){
        Basis b;bool ok=true;
        for(auto e:distinct)if((mask&e.mask)==e.mask&&!b.add(e.row)){ok=false;break;}
        if(!ok)continue;
        int n=__builtin_popcount(mask);++count[n];
        if(n<11)continue;
        if(n>12)return false;
        for(unsigned r=mask;r;r=(r-1)&mask){
            if(__builtin_popcount(r)!=11)continue;
            ++repeated_tests;Basis c=b;bool consistent=true;
            for(int i=0;i<16;++i)if((r&(1u<<i))&&(mask&repeat[i].mask)==repeat[i].mask)
                if(!c.add(repeat[i].row)){consistent=false;break;}
            if(consistent)return false;
        }
    }
    const array<long long,17> expect={0,16,120,560,1820,4368,8008,11440,12870,11248,6200,1312,72,0,0,0,0};
    cout<<"scalar support counts";for(int i=1;i<=16;++i)cout<<" "<<count[i];cout<<endl;
    cout<<"repeat tests="<<repeated_tests<<endl;
    return count==expect&&repeated_tests==1312+72*12;
}
long long admissible=0,certified=0;
vector<int> v;
bool hist(int left,int cap,int nr,int n5,int n7){
    if(left==0){
        if(!parallel_ok(v))return true;
        ++admissible;
        for(int m=0;m<3;++m)for(int f=0;f<2;++f)if(greedy(v,m,f)){++certified;return true;}
        cout<<"SURVIVOR";for(int n:v)cout<<" "<<n;cout<<endl;return false;
    }
    if(v.size()==12||left>(12-(int)v.size())*cap)return true;
    for(int n=min(cap,left);n>=1;--n){
        int r=nr+(n>=2),h5=n5+(n>=5),h7=n7+(n>=7);
        if(r>10||h5>8||h7>5)continue;
        v.push_back(n);
        bool ok=hist(left-n,n,r,h5,h7);
        v.pop_back();if(!ok)return false;
    }
    return true;
}
int main(){
    if(!scalar())return 1;
    if(!hist(79,19,0,0,0))return 2;
    cout<<"mass=79 d=2 admissible="<<admissible<<" certified="<<certified<<endl;
    return admissible==291999&&certified==admissible?0:3;
}
