// Exact finite certificate for annular cross-blocker extraction.
// g++ -O3 -std=c++17 annular_cross_agent51.cpp -o annular && ./annular
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Word = array<int,9>;

vector<Word> words(int m) {
    vector<Word> out;
    for (int a=0;a<=m;++a) for (int b=0;b<=m-a;++b)
    for (int c=0;c<=m-a-b;++c) for (int d=0;d<=m-a-b-c;++d) {
        array<int,5> cnt{a,b,c,d,m-a-b-c-d};
        Word x{}; int j=0;
        for (int p=0;p<5;++p) for (int z=0;z<cnt[p];++z) x[j++]=p;
        out.push_back(x);
    }
    return out;
}
int root(array<int,10>& d,int a) {while(d[a]!=a) a=d[a]; return a;}
bool forest(const Word& a,const Word& b,int m) {
    array<int,10> d; iota(d.begin(),d.end(),0);
    for (int i=0;i<m;++i) {
        int x=root(d,a[i]),y=root(d,5+b[i]);
        if(x==y) return false;
        d[x]=y;
    }
    return true;
}
vector<int> hard_places(const Word& a,int m,int dir) {
    bool constant=true;
    for(int i=1;i<m;++i) if(a[i]!=a[0]) constant=false;
    vector<int> out;
    for(int i=0;i<m;++i)
        if(constant || a[i]!=a[(i-dir+m)%m]) out.push_back(i);
    return out;
}
int cycle_alpha(int m,int allowed,int E) {
    int ans=0;
    for(int first=0;first<=1;++first) {
        if(first && !(allowed&1)) continue;
        int d0=first?-100:0,d1=first?1:-100;
        for(int i=1;i<m;++i) {
            int n0=max(d0,d1),n1=-100;
            if(allowed>>i&1) n1=1+max(d0,(E>>(i-1)&1)?-100:d1);
            d0=n0; d1=n1;
        }
        ans=max(ans,(first && (E>>(m-1)&1))?d0:max(d0,d1));
    }
    return ans;
}
int best(int m,const Word& a,const Word& b,int ha,int hb,int dir,int banned) {
    Word fa{},fb{}; int E=0,ans=0;
    for(int i=0;i<m;++i) {
        fa[i]=(1<<a[i]) | (i==ha?1<<((a[i]+4)%5):0);
        fb[i]=(1<<b[i]) | (i==hb?1<<((b[i]+5-dir)%5):0);
    }
    for(int i=0;i<m;++i) {
        int j=(i+1)%m;
        if(!(fa[i]&fa[j]) && !(fb[i]&fb[j])) E|=1<<i;
    }
    for(int p=0;p<5;++p) for(int q=0;q<5;++q) {
        int pa=(1<<p)|(1<<((p+2)%5)),pb=(1<<q)|(1<<((q+2)%5));
        int allow=0;
        for(int i=0;i<m;++i)
            if(!(fa[i]&pa) && !(fb[i]&pb) && !(banned>>i&1)) allow|=1<<i;
        ans=max(ans,cycle_alpha(m,allow,E));
    }
    return ans;
}
int main() {
    long long total_soft=0,total_boundary=0,total_hard=0;
    cout<<"m soft_profiles min_full boundary_profiles min_boundary one_hard_profiles min_hard\n";
    for(int m=1;m<=9;++m) {
        auto W=words(m); long long ns=0,nb=0,nh=0;
        int ms=99,mb=99,mh=99;
        for(const auto& a:W) for(const auto& v:W) for(int shift=0;shift<m;++shift) {
            Word b{}; for(int i=0;i<m;++i) b[i]=v[(i+shift)%m];
            if(!forest(a,b,m)) continue;
            int full=best(m,a,b,-1,-1,1,0); ++ns; ms=min(ms,full);
            if(full<m/2) return 1;
            for(int z=0;z<m;++z) {
                int val=best(m,a,b,-1,-1,1,(1<<z)|(1<<((z+1)%m)));
                ++nb; mb=min(mb,val);
                if(val<(m-1)/2) return 2;
            }
            for(int dir:{-1,1}) {
                for(int ha:hard_places(a,m,1)) {
                    int val=best(m,a,b,ha,-1,dir,0); ++nh; mh=min(mh,val);
                    if(val<m/2) return 3;
                }
                for(int hb:hard_places(b,m,dir)) {
                    int val=best(m,a,b,-1,hb,dir,0); ++nh; mh=min(mh,val);
                    if(val<m/2) return 4;
                }
            }
        }
        cout<<m<<" "<<ns<<" "<<ms<<" "<<nb<<" "<<mb<<" "<<nh<<" "<<mh<<"\n";
        total_soft+=ns; total_boundary+=nb; total_hard+=nh;
    }
    cout<<"PASS "<<total_soft<<" soft, "<<total_boundary<<" boundary, "<<total_hard<<" one-hard\n";
}
