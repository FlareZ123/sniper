// Exact reference replay of the broadened spectra; no floating point.
// Dependency: ArchdeaconOdd24.cpp blob 521081336dd1b98a07d9e70a5c6ae0b2bc90a603.
// g++ -O3 -std=c++17 ArchdeaconWide136.cpp -o wide136
// ./wide136             # widened chain through 14 (may take several minutes)
// ./wide136 overlap17   # narrower A24 chain followed by new 18 overlap test
#include <climits>
#define main archdeacon24_main
#include "ArchdeaconOdd24.cpp"
#undef main

static long long countClasses(const GlueResult& g){
    long long k=0; for(const auto& [s,classes]:g.low) k+=classes.size(); return k;
}
static long long countProfiles(const GlueResult& g){
    long long k=0; for(const auto& [s,prof]:g.prof) k+=prof.size(); return k;
}
static int nextSlack(int m,int u){
    int g=std::gcd(4*C(m-4,3),10*C(m-5,2));
    int r=84*C(m,7)%g;
    return u+1+(r-(u+1)%g+g)%g;
}
int main(int argc,char** argv){
    init(); bool narrow=argc>1&&string(argv[1])=="overlap17";
    auto a=tight5(); assert(a.size()==3);
    const int cost[4]={0,2,narrow?7:8,narrow?18:20};
    const int sizes[4]={3,7,narrow?10:14,narrow?34:86};
    for(int m=6;m<=8;m++){
        auto g=allglue(a,100000000,cost[m-5]);
        assert(countClasses(g)==sizes[m-5]); report(m,g); a=collect(g,m);
    }
    int u=narrow?1224:1500;
    int c9=narrow?36:41;
    auto g=allglue(a,u,c9); assert(countClasses(g)==(narrow?31:58));
    assert(g.low.begin()->first==344); report(9,g); a=collect(g,9);
    const int wideCuts[]={4620,11950,27426,57456,111768};
    const int wideSizes[]={120,264,382,554,856};
    const int wideProfiles[]={36,40,96,82,169};
    const int narrowCuts[]={3840,10000,23128,48832,95808,177480,312620,529100};
    const int narrowSizes[]={32,45,59,65,78,58,27,5};
    const int minS[]={1440,5600,15568,35504,77088,151200,287760,513128};
    int l=344;
    for(int m=10;m<=(narrow?17:14);m++){
        int h=nextSlack(m-1,u);
        int cap=narrow?narrowCuts[m-10]:wideCuts[m-10];
        assert(1LL*(m-7)*cap<l+1LL*(m-1)*h);
        assert(1LL*(m-7)*nextSlack(m,cap)>=l+1LL*(m-1)*h);
        g=allglue(a,cap); assert(countClasses(g)==(narrow?narrowSizes[m-10]:wideSizes[m-10]));
        if(!narrow) assert(countProfiles(g)==wideProfiles[m-10]);
        assert(g.low.begin()->first==minS[m-10]); report(m,g);
        l=minS[m-10];u=cap;a=collect(g,m);
    }
    if(narrow){
        g=allglue(a,880000);assert(countClasses(g)==1);
        assert(g.low.begin()->first==870688);
        assert(g.prof.at(870688).count({1778,1008})==1);
        auto b=collect(g,18); assert(b.size()==1);
        map<int,int> h;
        for(int i=0;i<18;i++){auto [p,c]=profile(erase(b[0],i));++h[slack(17,p,c)];}
        assert(h.size()==3&&h[513128]==4&&h[523952]==7&&h[551056]==7);
        report(18,g);return 0;
    }
    assert(nextSlack(14,u)==111888);
    long long min1=LLONG_MAX,min2=LLONG_MAX;
    for(auto& [s,prof]:g.prof)for(auto [p,c]:prof){
        assert(s==slack(14,p,c));
        min1=min(min1,13LL*s-4080LL*p);
        min2=min(min2,47LL*s-20400LL*p);
    }
    assert(min1==-1462656&&min2==-8960064);
    assert(13LL*111888-4080LL*715==min1);
    assert(47LL*111888-20400LL*697==min2);
    cout<<"PASS both exact tilted inequalities"<<endl;
}
