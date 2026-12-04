// Exact normalized search for uniform-weight-two rank-six F_2-linear sets.
// Every possible extension coset is generated from a pair of required repairs.
// Usage: uniform_rank6_odd_fields 7|9|11|13 [full]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;

struct Field {
    int n,Q,mod;
    vector<uint16_t> tab,inv;
    Field(int degree,int polynomial):n(degree),Q(1<<n),mod(polynomial),tab(Q*Q),inv(Q) {
        for(int a=0;a<Q;++a)for(int b=0;b<Q;++b)tab[a*Q+b]=raw(a,b);
        for(int a=1;a<Q;++a) {inv[a]=power(a,Q-2);assert(mul(a,inv[a])==1);}
    }
    int raw(int a,int b)const {
        int r=0;while(b) {if(b&1)r^=a;b>>=1;a<<=1;if(a&Q)a^=mod;}return r;
    }
    int mul(int a,int b)const{return tab[a*Q+b];}
    int power(int a,int k)const {int r=1;while(k){if(k&1)r=mul(r,a);a=mul(a,a);k>>=1;}return r;}
    int canonical(int a)const {
        assert(a>1);
        return min({a,a^1,int(inv[a]),int(inv[a^1]),mul(a,inv[a^1]),mul(a^1,inv[a])});
    }
    int slope(int v)const {int x=v&(Q-1),y=v>>n;assert(v);return x?mul(y,inv[x]):Q;}
};
using Key=array<uint16_t,12>;
struct Candidate {int rep,mask;Key key;};
struct Summary {long long cases=0,raw=0,admissible=0,pairs=0,valid=0;int maxGroup=0;};

int main(int argc,char**argv) {
    assert(argc>=2);
    int n=stoi(argv[1]);
    int polynomial=n==7?0x83:n==9?0x211:n==11?0x805:n==13?0x201b:0;
    assert(polynomial);
    bool full=argc>2&&string(argv[2])=="full";
    Field F(n,polynomial);
    set<int> classes;
    for(int a=2;a<F.Q;++a)classes.insert(F.canonical(a));
    assert(int(classes.size())==(F.Q-2)/6);
    map<int,int> firstClasses; // representative -> exact Frobenius orbit size
    set<int> seen;
    for(int a:classes)if(!seen.count(a)) {
        set<int> orbit;
        int t=a;
        do {orbit.insert(t);t=F.canonical(F.mul(t,t));}while(t!=a);
        for(int x:orbit)seen.insert(x);
        if(full)for(int x:orbit)firstClasses[x]=1;
        else firstClasses[*orbit.begin()]=int(orbit.size());
    }
    assert(seen==classes);
    cout<<"# degree="<<n<<" Q="<<F.Q<<" polynomial="<<polynomial
        <<" scalar_classes="<<classes.size()<<" first_classes="<<firstClasses.size()
        <<" full="<<full<<"; all nonzero inverses checked\n";
    cout<<"a\tb\torbit\tsingletons\theavy\tpair_generated_cosets\tadmissible_cosets\tnew_support_groups\tmax_group\tmatching_planes\tvalid_extensions\n";
    Summary total,weighted;
    for(auto [a,orbit]:firstClasses)for(int b:classes) {
        array<int,4>A={0,1,a,a^1},B={0,1,b,b^1};
        vector<int> V;
        for(int x:A)for(int y:B)V.push_back(x|(y<<n));
        vector<int> base(F.Q+1),singletonIndex(F.Q+1,-1);
        vector<int> points;
        for(int v:V)if(v)++base[F.slope(v)];
        int singles=0,heavy=0;
        for(int t=0;t<=F.Q;++t) {
            assert(base[t]==0||base[t]==1||base[t]==3);
            if(base[t]==1)singletonIndex[t]=singles++;
            if(base[t]==3)++heavy;
        }
        for(int v:V)if(v&&base[F.slope(v)]==1)points.push_back(v);
        assert(singles==int(points.size()));
        assert(singles==(a==b?6:9)&&heavy==(a==b?3:2));
        int repairCount=singles/3;
        const int pivotA=1<<(31-__builtin_clz(unsigned(a)));
        const int pivotB=1<<(31-__builtin_clz(unsigned(b)));
        auto reduce=[&](int x,int y) {
            if(x&pivotA)x^=a;
            if(y&pivotB)y^=b;
            x&=~1;y&=~1;
            return x|(y<<n);
        };
        // All cosets repairing >=2 old singleton directions arise here.
        vector<int> rawCandidates;
        for(size_t i=0;i<points.size();++i)for(size_t j=i+1;j<points.size();++j) {
            int xi=points[i]&(F.Q-1), yi=points[i]>>n;
            int xj=points[j]&(F.Q-1), yj=points[j]>>n;
            int det=F.mul(xi,yj)^F.mul(yi,xj);
            assert(det);
            int idet=F.inv[det];
            array<pair<int,int>,4> basis={pair{1,0},pair{a,0},pair{0,1},pair{0,b}};
            vector<int> span={0};
            for(auto [x,y]:basis) {
                int alpha=F.mul(F.mul(x,yj)^F.mul(y,xj),idet);
                int r=reduce(F.mul(alpha,xi),F.mul(alpha,yi));
                if(find(span.begin(),span.end(),r)==span.end()) {
                    int old=int(span.size());
                    for(int k=0;k<old;++k)span.push_back(span[k]^r);
                }
            }
            assert(span.size()==4); // pair-intersection quotient dimension exactly two
            for(int r:span)if(r)rawCandidates.push_back(r);
        }
        sort(rawCandidates.begin(),rawCandidates.end());
        rawCandidates.erase(unique(rawCandidates.begin(),rawCandidates.end()),rawCandidates.end());
        assert(rawCandidates.size()<=3*points.size()*(points.size()-1)/2);
        map<Key,vector<int>> groups;
        vector<Candidate> candidates;
        map<int,int> index;
        for(int c:rawCandidates) {
            bool good=true;
            int mask=0,newSize=0,oldIncidences=0;
            array<uint16_t,16> newSlopes{};
            for(int v:V) {
                int t=F.slope(c^v);
                if(base[t]==3) {good=false;break;}
                if(base[t]==1) {mask|=1<<singletonIndex[t];++oldIncidences;}
                else newSlopes[newSize++]=t;
            }
            if(!good)continue;
            int repairs=__builtin_popcount(unsigned(mask));
            assert(oldIncidences==2*repairs);
            if(repairs!=repairCount)continue;
            assert(newSize==16-2*repairCount);
            sort(newSlopes.begin(),newSlopes.begin()+newSize);
            assert(adjacent_find(newSlopes.begin(),newSlopes.begin()+newSize)==newSlopes.begin()+newSize);
            Key key;key.fill(F.Q);
            copy(newSlopes.begin(),newSlopes.begin()+newSize,key.begin());
            index[c]=int(candidates.size());
            candidates.push_back({c,mask,key});groups[key].push_back(c);
        }
        int maximumGroup=0,matchingPlanes=0,valid=0;
        for(auto &[key,group]:groups) {
            maximumGroup=max(maximumGroup,int(group.size()));
            for(size_t i=0;i<group.size();++i)for(size_t j=i+1;j<group.size();++j) {
                int c=group[i],d=group[j],e=c^d;
                if(e<=d||!index.count(e))continue;
                const auto&C=candidates[index[c]];
                const auto&D=candidates[index[d]];
                const auto&E=candidates[index[e]];
                if(E.key!=key)continue;
                ++matchingPlanes;
                if((C.mask&D.mask)||(C.mask&E.mask)||(D.mask&E.mask))continue;
                assert((C.mask|D.mask|E.mask)==(1<<singles)-1);
                vector<int> complete=base;
                for(int r:{c,d,e})for(int v:V)++complete[F.slope(r^v)];
                int support=0;
                for(int count:complete) {assert(count==0||count==3);support+=bool(count);}
                assert(support==21);
                ++valid;
                cerr<<"WITNESS n="<<n<<" a="<<a<<" b="<<b<<" c="<<c<<" d="<<d<<'\n';
            }
        }
        for(auto [sum,weight]:{pair{&total,1},pair{&weighted,orbit}}) {
            sum->cases+=weight;sum->raw+=weight*rawCandidates.size();
            sum->admissible+=weight*candidates.size();sum->pairs+=weight*matchingPlanes;
            sum->valid+=weight*valid;sum->maxGroup=max(sum->maxGroup,maximumGroup);
        }
        cout<<a<<'\t'<<b<<'\t'<<orbit<<'\t'<<singles<<'\t'<<heavy<<'\t'
            <<rawCandidates.size()<<'\t'<<candidates.size()<<'\t'<<groups.size()<<'\t'
            <<maximumGroup<<'\t'<<matchingPlanes<<'\t'<<valid<<'\n';
    }
    auto printSummary=[&](const char*name,const Summary&s) {
        cout<<"# "<<name<<" cases="<<s.cases<<" pair_generated_cosets="<<s.raw
            <<" admissible="<<s.admissible<<" max_group="<<s.maxGroup
            <<" matching_planes="<<s.pairs<<" valid_extensions="<<s.valid<<'\n';
    };
    printSummary("SUMMARY",total);printSummary("WEIGHTED",weighted);
    assert(weighted.cases==int64_t(classes.size())*int64_t(classes.size()));
    return total.valid?2:0;
}
