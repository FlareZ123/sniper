#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <algorithm>
#include <vector>
using U=uint64_t;
static int pop(U a){return __builtin_popcountll(a);}
// Deliberately use unordered element pairs, not the author's shifted-mask OR.
static int excess(U a){
    if(!a) return 0;
    int v[29],k=0;
    while(a){v[k++]=__builtin_ctzll(a);a&=a-1;}
    U s=0,d=0;
    for(int i=0;i<k;++i)for(int j=0;j<=i;++j){s|=U(1)<<(v[i]+v[j]);d|=U(1)<<(v[i]-v[j]);}
    return pop(s)-2*pop(d)+1;
}
static U binom(int n,int k){U a=1;for(int i=1;i<=k;i++)a=a*(n+1-i)/i;return a;}
static void show(U a){std::cout<<'{';bool first=true;for(int i=0;i<29;++i)if((a>>i)&1){if(!first)std::cout<<',';first=false;std::cout<<i;}std::cout<<'}';}
static std::set<int> sumset(const std::set<int>& a,const std::set<int>& b){std::set<int> r;for(int x:a)for(int y:b)r.insert(x+y);return r;}
static int literalExcess(const std::set<int>& a){std::set<int>d;for(int x:a)for(int y:a)d.insert(x-y);return int(sumset(a,a).size())-int(d.size());}
static std::set<int> comp(int n,const std::set<int>& a,const std::set<int>& b){std::set<int>c;for(int i=0;i<n;++i)if(!a.count(i)&&!b.count(i))c.insert(i);return c;}
static void witness(int n,const std::set<int>&a,const std::set<int>&b,bool tail=false){
    for(int x:a)assert(0<=x&&x<n&&!b.count(x));
    for(int x:b)assert(0<=x&&x<n);
    auto c=comp(n,a,b);assert(literalExcess(a)>0&&literalExcess(b)>0&&literalExcess(c)>0);if(tail)assert(literalExcess(c)==1);
}
static void tail(){
    const std::set<int>a={0,2,3,4,7,11,12,14};std::set<int>b={13,15,16,17,20,24,25,27};
    witness(28,a,b);b.insert(28);b.insert(29);witness(30,a,b);witness(31,a,b);
    b={15,16,18,19,20,23,27,28,30,31};witness(32,a,b);b.insert(32);witness(33,a,b);witness(34,a,b);
    const std::set<int> h={2,4,5,6,9,13,14,16},j={3,5,6,10,13,14,15,17};
    for(int n=35;n<=63;++n){b.clear();for(int y:j)b.insert(n-1-y);witness(n,h,b,true);}
    auto l=comp(32,h,{}),r=comp(32,j,{});auto sl=sumset(l,l),sr=sumset(r,r),sc=sumset(l,r);
    for(int i=0;i<32;++i){assert(bool(sl.count(i))==(i!=5));assert(sr.count(i));if(i<16)assert(bool(sc.count(i))==(i!=6));}
    std::cout<<"PASS direct signed-set witnesses 28,30..63; exact fringe defects 5 and 6\n";
}
int main(int argc,char** argv){
    // Every nonempty set has unique translate with minimum 0. Enumerate the
    // remaining k-1 positions as combinations of 1..28, via Gosper's successor.
    std::array<std::vector<U>,11> pools;
    const U limit=U(1)<<28;
    U total=0;
    for(int k=1;k<=10;++k){
        U shapes=0,expanded=0,mstdShapes=0;
        U x=(U(1)<<(k-1))-1;
        for(;;){
            U a=1|(x<<1);int m=63-__builtin_clzll(a);int nt=29-m;
            ++shapes;expanded+=nt;
            if(excess(a)>0){++mstdShapes;for(int t=0;t<nt;++t)pools[k].push_back(a<<t);}
            if(k==1)break;
            U low=x&(-x),next=x+low;
            x=next|(((x^next)/low)>>2);
            if(x>=limit)break;
        }
        assert(shapes==binom(28,k-1));assert(expanded==binom(29,k));total+=expanded;
        std::cout<<k<<" shapes="<<shapes<<" expanded="<<expanded<<" MSTD_shapes="<<mstdShapes<<" MSTD_sets="<<pools[k].size()<<'\n';
        assert((pools[k].size()==std::array<U,11>{0,0,0,0,0,0,0,0,32,192,664}[k]));
    }
    assert(total==36519555);
    if(argc==2 && std::string(argv[1])=="--pool"){
        for(int k=8;k<=10;++k){std::sort(pools[k].begin(),pools[k].end());std::cout<<"pool"<<k<<"=[";for(U a:pools[k])std::cout<<a<<',';std::cout<<"]\n";}
    }
    // For n<=29, each class >=8. Sort sizes: a<=9 and b<=10.
    // Use lexicographic (size,mask) order for all three classes, including
    // any tie with the forced complement, so every partition occurs once.
    for(int n=24;n<=29;++n){
        U all=(U(1)<<n)-1, pairs=0, rawPairs=0, partitions=0;
        for(int i=8;i<=9;++i)for(int j=i;j<=10;++j){
            int k=n-i-j;if(k<j)continue;
            for(U a:pools[i])if((a&all)==a)
            for(U b:pools[j])if((b&all)==b && !(a&b) && (i!=j||a<b)){
                ++rawPairs;U c=all^(a|b);
                assert(pop(c)==k);
                if(j==k && b>=c)continue;
                ++pairs;
                if(excess(c)>0){
                    ++partitions;show(a);std::cout<<' ';show(b);std::cout<<' ';show(c);
                    std::cout<<" excess="<<excess(a)<<','<<excess(b)<<','<<excess(c)<<'\n';
                }
            }
        }
        std::cout<<"n="<<n<<" rawPairs="<<rawPairs<<" canonicalPairs="<<pairs<<" partitions="<<partitions<<'\n';
        assert(partitions==(n==28?2:0));
        assert((rawPairs==std::array<U,6>{12,15,100,358,803,2317}[n-24]));
        assert((pairs==std::array<U,6>{9,15,89,286,760,2104}[n-24]));
    }
    std::cout<<"PASS independent normalized subset and forced complement census\n";
    tail();
}
