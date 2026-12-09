// Exact finite regression for the all-split-graph fort bound and equality theorem.
// g++ -std=c++17 -O3 -Wall -Wextra check-split-bound-agent27.cpp -o check_split_bound
// ./check_split_bound 9
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
vector<Mask> directForts(const vector<Mask>& a){
    const Mask full=(1u<<a.size())-1; vector<Mask> ans;
    for(Mask f=1;f<=full;f++){
        bool ok=true;
        for(Mask g:ans)if((g&f)==g){ok=false;break;}
        if(!ok)continue;
        for(Mask u=full^f;u;u&=u-1)if(pc(a[first(u)]&f)==1){ok=false;break;}
        if(ok)ans.push_back(f);
    }
    return ans;
}
bool forces(const vector<Mask>& a,Mask blue){
    const Mask full=(1u<<a.size())-1;
    while(blue!=full){
        Mask add=0;
        for(Mask s=blue;s;s&=s-1){Mask w=a[first(s)]&~blue;if(pc(w)==1)add|=w;}
        if(!add)return false;
        blue|=add;
    }
    return true;
}
int zeroForcing(const vector<Mask>& a){
    const Mask full=(1u<<a.size())-1;
    int best=a.size();
    for(Mask s=0;s<=full;s++)if(pc(s)<best&&forces(a,s))best=pc(s);
    return best;
}
// Check the structural characterization independently by inspecting all potential
// center sets, then counting perfect matchings of the pair/center incidence.
bool equalityStructure(const vector<Mask>& a){
    int n=a.size();if(n%3)return false;int t=n/3;
    Mask full=(1u<<n)-1;
    for(Mask C=0;C<=full;C++)if(pc(C)==t){
        Mask I=full^C;bool ok=true;
        for(Mask s=C;s;s&=s-1){int v=first(s);if((a[v]&C)!=(C^(1u<<v))){ok=false;break;}}
        if(!ok)continue;
        map<Mask,int> groups;
        for(Mask s=I;s;s&=s-1){int v=first(s);if(a[v]&I){ok=false;break;}groups[a[v]&C]++;}
        if(!ok||int(groups.size())!=t)continue;
        vector<Mask> N;
        for(auto [neigh,multiplicity]:groups){if(multiplicity!=2){ok=false;break;}N.push_back(neigh);}
        if(!ok)continue;
        int count=0;
        function<void(int,Mask)> match=[&](int i,Mask avail){
            if(count>1)return;
            if(i==t){count++;return;}
            for(Mask s=N[i]&avail;s;s&=s-1)match(i+1,avail^(s&-s));
        };
        match(0,C);
        if(count==1)return true;
    }
    return false;
}
int main(int argc,char**argv){
    int maxn=argc>1?atoi(argv[1]):9;assert(maxn>=1&&maxn<=15);
    uint64_t total=0,totalForts=0,totalEq=0,totalBorder=0,totalZF=0;
    for(int n=1;n<=maxn;n++){
        uint64_t cases=0,forts=0,eq=0,border=0,zchecks=0;
        for(int k=0;k<=n;k++){
            int p=n-k;Mask clique=(1u<<k)-1;
            vector<Mask> a(n),types(p);
            for(int i=0;i<k;i++)a[i]=clique^(1u<<i);
            function<void(int,Mask)> go=[&](int j,Mask low){
                if(j<p){for(Mask s=low;s<=clique;s++){types[j]=s;go(j+1,s);}return;}
                for(int i=0;i<k;i++)a[i]=clique^(1u<<i);
                for(int i=0;i<p;i++){
                    a[k+i]=types[i];for(Mask s=types[i];s;s&=s-1)a[first(s)]|=1u<<(k+i);
                }
                auto F=directForts(a);int f=F.size();
                assert(3*f>=n);
                bool equality=3*f==n;
                assert(equality==equalityStructure(a));
                if(equality||p==2*k-1||p==2*k-2||n<=7){
                    int z=zeroForcing(a);assert(z>=k-1&&z>=p-k&&z<=f);
                    if(equality)assert(z==n/3);
                    if(p==2*k-1)assert(z>=k);
                    if(p==2*k-2&&z==k-1)assert(f>=k);
                    zchecks++;
                }
                cases++;forts+=f;eq+=equality;border+=(p==2*k-1||p==2*k-2);
            };
            go(0,0);
        }
        cout<<n<<" partitions="<<cases<<" minimal_forts="<<forts<<" equality="<<eq<<" borderline="<<border<<" forcing_checks="<<zchecks<<endl;
        total+=cases;totalForts+=forts;totalEq+=eq;totalBorder+=border;totalZF+=zchecks;
    }
    cout<<"PASS partitions="<<total<<" minimal_forts="<<totalForts<<" equality="<<totalEq<<" borderline="<<totalBorder<<" forcing_checks="<<totalZF<<endl;
}
