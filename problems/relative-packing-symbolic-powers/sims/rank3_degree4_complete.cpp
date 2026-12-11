// Exact rank-three degree-four completion search, standard C++17 only.
// Input: rank3_degree4_profiles.py --machine.  The profile generator is part of the proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;using Edges=vector<Mask>;
int pc(Mask x){return __builtin_popcount(x);}Mask low(Mask x){return x&(0u-x);}
bool hits(const Edges& es,Mask c){for(Mask e:es)if(!(e&c))return false;return true;}
bool contains(const Edges& es,Mask e){return find(es.begin(),es.end(),e)!=es.end();}
bool subset(const Edges& a,const Edges& b){return includes(b.begin(),b.end(),a.begin(),a.end());}
struct Profile {int m,n;Mask S,D;Edges W;vector<int> rows;};
struct Stats {uint64_t candidates=0,nodes=0,dead=0,critical=0,minor=0,weighted=0,tests=0;};
struct Search {
    Mask S,D,V;Edges W,tight,retained;vector<vector<Mask>> sym;set<Edges> seen;Stats st;bool trace;
    Search(const Profile& p,bool tr):S(p.S),D(p.D),V(S|D),W(p.W),trace(tr){
        for(Mask a=S;a;a-=low(a))for(Mask b=a-low(a);b;b-=low(b))if(hits(W,D|low(a)|low(b)))tight.push_back(D|low(a)|low(b));
        for(Mask a=S;a;a-=low(a))for(Mask b=a-low(a);b;b-=low(b))for(Mask c=b-low(b);c;c-=low(c))for(Mask e=c-low(c);e;e-=low(e)){
            Mask T=low(a)|low(b)|low(c)|low(e);if(hits(W,T))tight.push_back(T);
        }
        // Independent check that the seven witness edges force tau_a >= 4.
        for(Mask a=V;a;a-=low(a))if(hits(W,low(a)))throw runtime_error("cover <=2");
        for(Mask a=S;a;a-=low(a)){
            if(hits(W,D|low(a)))throw runtime_error("cover <=3");
            for(Mask b=a-low(a);b;b-=low(b)){
                if(hits(W,low(a)|low(b)))throw runtime_error("cover <=2");
                for(Mask c=b-low(b);c;c-=low(c))if(hits(W,low(a)|low(b)|low(c)))throw runtime_error("cover <=3");
            }
        }
        for(Mask R=1;R<=V;++R)if(pc(R)>=3||((R&D)&&pc(R)==2))retained.push_back(R);
        stable_sort(retained.begin(),retained.end(),[](Mask a,Mask b){return pc(a)<pc(b);});
        // Automorphisms of the marked witness, including equal incidence classes.
        array<vector<int>,128> classes;for(int i=0;i<p.n;++i)classes[p.rows[i]].push_back(i);
        array<int,4> perm={0,1,2,3};
        do {
            bool ok=true;for(int j=0;j<4;++j)if((j<p.m)!=(perm[j]<p.m))ok=false;
            if(!ok)continue;
            for(bool swap:{false,true}){
                vector<int> active;array<int,128> target{};
                for(int a=1;a<128;++a)if(!classes[a].empty()){
                    int b=0;for(int i=0;i<3;++i)if(a>>i&1)b|=1<<(swap&&i<2?1-i:i);
                    for(int j=0;j<4;++j)if(a>>(j+3)&1)b|=1<<(perm[j]+3);
                    target[a]=b;active.push_back(a);
                }
                bool match=true;for(int a:active)if(classes[a].size()!=classes[target[a]].size())match=false;
                if(!match)continue;
                vector<Mask> bitimage(p.n);
                function<void(size_t)> gen=[&](size_t k){
                    if(k==active.size()){
                        vector<Mask> mp(V+1);for(Mask e=1;e<=V;++e)mp[e]=mp[e-low(e)]|bitimage[__builtin_ctz(e)];
                        Edges image;for(Mask e:W)image.push_back(mp[e]);sort(image.begin(),image.end());assert(image==W&&mp[S]==S&&mp[D]==D);sym.push_back(move(mp));return;
                    }
                    int a=active[k];auto dest=classes[target[a]];
                    do {for(size_t z=0;z<dest.size();++z)bitimage[classes[a][z]]=Mask(1)<<dest[z];gen(k+1);}while(next_permutation(dest.begin(),dest.end()));
                };gen(0);
            }
        }while(next_permutation(perm.begin(),perm.end()));
        assert(!sym.empty());
    }
    Edges canonical(const Edges& es){
        Edges added;for(Mask e:es)if(!contains(W,e))added.push_back(e);Edges best=added;
        for(const auto& mp:sym){Edges x;for(Mask e:added)x.push_back(mp[e]);sort(x.begin(),x.end());if(x<best)best=move(x);}return best;
    }
    bool good(const Edges& es){
        ++st.tests;
        for(size_t i=0;i<es.size();++i){if(!es[i])return false;for(size_t j=0;j<i;++j){Mask z=es[i]&es[j];if(z==es[i]||z==es[j])return false;}}
        Mask covered=0;for(Mask c:tight)if(hits(es,c)){covered|=c;if(covered==V)break;}if(covered!=V)return false;
        // For each selected E, the residual capacities allow a cover of cost <=2.
        // This alone forbids a weighted packing of four, by removing any member.
        for(Mask e:es){
            Mask zero=e&S;Edges miss;for(Mask f:es)if(!(f&zero))miss.push_back(f);
            if(miss.empty())continue;
            Mask common=V;for(Mask f:miss)common&=f;
            if(common)continue; // any single vertex has residual cost <=2
            Mask allowed=(S^zero)|(e&D);bool ok=false;
            for(Mask a=allowed;a&&!ok;a-=low(a)){
                Mask b=allowed^low(a);for(Mask f:miss)if(!(f&low(a))){b&=f;if(!b)break;}
                if(b)ok=true;
            }
            if(!ok)return false;
        }
        return true;
    }
    Edges expand(const Edges& p,bool weighted){Edges x=p;if(weighted)for(Mask e:p)if(e&D)x.push_back((e^D)|(D<<1));return x;}
    // Remove redundant supersets, but do not discard an empty member.
    Edges minimal(Edges p){
        sort(p.begin(),p.end(),[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});
        Edges x;for(Mask e:p){bool dominated=false;for(Mask f:x)if((e&f)==f){dominated=true;break;}if(!dominated)x.push_back(e);}return x;
    }
    bool pack_rec(const Edges& p,size_t start,Mask used,int need){
        if(!need)return true;
        for(size_t i=start;i+size_t(need)<=p.size();++i)if(!(p[i]&used)&&pack_rec(p,i+1,used|p[i],need-1))return true;
        return false;
    }
    bool pack(const Edges& p,int t){if(contains(p,0))return true;return pack_rec(p,0,0,t);}
    bool small_cover(const Edges& p,Mask R,int t){
        if(!t)return p.empty();
        if(pc(R)<t)return true;
        function<bool(Mask,Mask,int)> gen=[&](Mask a,Mask c,int k){
            if(!k)return hits(p,c);
            for(;pc(a)>=k;a-=low(a))if(gen(a-low(a),c|low(a),k-1))return true;
            return false;
        };return gen(R,0,t);
    }
    int violation(Edges p,Mask R){
        if(p.empty()||contains(p,0))return 0;
        p=minimal(move(p));
        Mask common=R;for(Mask e:p)common&=e;if(common)return 0;
        int nu=min(4,pc(R));while(nu>1&&!pack(p,nu))--nu;
        if(nu>=4||small_cover(p,R,nu))return 0;
        return nu+1;
    }
    bool critical(const Edges& cur,const Edges& av){
        Edges all=cur;all.insert(all.end(),av.begin(),av.end());
        for(Mask a=S;a;a-=low(a)){
            Edges p;for(Mask e:all)p.push_back(e&~low(a));
            if(!pack(minimal(expand(p,true)),4))return false;
        }
        return true;
    }
    bool repairs(const Edges& cur,const Edges& av,int t,Mask R,Mask del,bool weighted,size_t cutoff,vector<Edges>& rr){
        Edges cp,ae,ap;for(Mask e:cur)if(!(e&del)){assert(e&R);cp.push_back(e&R);}
        for(Mask e:av)if(!(e&del)){ae.push_back(e);ap.push_back(e&R);}
        // Enumerate by number of new original members.  Every repair has at most
        // t original members, even when a doubled-vertex member is used twice.
        for(int k=1;k<=t;++k){
            Edges chosen,proj;
            function<bool(size_t,Mask,int,int)> gen=[&](size_t start,Mask used,int dc,int left){
                if(!left){
                    for(const auto& r:rr)if(subset(r,chosen))return true;
                    Edges p=cp;p.insert(p.end(),proj.begin(),proj.end());
                    if(!pack(minimal(expand(p,weighted)),t))return true;
                    if(chosen.size()>1){Edges es=cur;es.insert(es.end(),chosen.begin(),chosen.end());if(!good(es))return true;}
                    rr.push_back(chosen);return rr.size()<cutoff;
                }
                for(size_t i=start;i+size_t(left)<=ae.size();++i){
                    Mask s=ap[i]&(weighted?S:V);int d=weighted&&bool(ap[i]&D);
                    if((s&used)||dc+d>2)continue;
                    chosen.push_back(ae[i]);proj.push_back(ap[i]);
                    bool ok=gen(i+1,used|s,dc+d,left-1);chosen.pop_back();proj.pop_back();if(!ok)return false;
                }
                return true;
            };
            if(!gen(0,0,0,k))return false;
        }
        return true;
    }
    void dfs(Edges cur,const Edges& universe){
        sort(cur.begin(),cur.end());if(!seen.insert(canonical(cur)).second)return;++st.nodes;
        if(!good(cur))throw runtime_error("invalid state");
        Edges av;for(Mask e:universe)if(!contains(cur,e)){Edges x=cur;x.push_back(e);if(good(x))av.push_back(e);}
        if(!critical(cur,av)){++st.critical;++st.dead;return;}
        vector<Edges> best;bool found=false;Mask bestR=0,bestDel=0;int bestT=0;bool bestWeighted=false;
        auto consider=[&](Mask R,Mask del,bool weighted){
            Edges p;for(Mask e:cur)if(!(e&del))p.push_back(e&R);
            int t=violation(expand(p,weighted),R|(weighted?(D<<1):0));if(!t)return false;
            ++st.minor;st.weighted+=weighted;vector<Edges> rr;
            if(repairs(cur,av,t,R,del,weighted,found?best.size():SIZE_MAX,rr)){
                assert(!found||rr.size()<best.size());best=move(rr);found=true;bestR=R;bestDel=del;bestT=t;bestWeighted=weighted;
                return best.size()<=1;
            }return false;
        };
        // Triangle-minor ordering only: exhaustive fallback is retained.
        set<pair<Mask,Mask>> tried;
        for(size_t i=0;i<cur.size();++i)for(size_t j=i+1;j<cur.size();++j)for(size_t k=j+1;k<cur.size();++k){
            Mask e=cur[i],f=cur[j],g=cur[k],del=V^(e|f|g);
            for(Mask a=(e&f)&~g;a;a-=low(a))for(Mask b=(e&g)&~f;b;b-=low(b))for(Mask c=(f&g)&~e;c;c-=low(c)){
                Mask R=low(a)|low(b)|low(c);if(tried.insert({R,del}).second&&consider(R,del,false))goto selected;
            }
        }
        if(found&&best.size()<=2)goto selected;
        for(Mask R:retained){Mask others=V^R;for(Mask del=0;;del=(del-others)&others){
            for(bool weighted:{true,false}){
                if(weighted&&(!(R&D)||R==V))continue;
                if(!weighted&&tried.count({R,del}))continue;
                if(consider(R,del,weighted))goto selected;
            }
            if(del==others)break;
        }if(found&&best.size()<=2)goto selected;}
        selected:
        if(!found){cerr<<"SURVIVING CLUTTER";for(Mask e:cur)cerr<<' '<<e;cerr<<" S="<<S<<" D="<<D<<'\n';throw runtime_error("no violated minor");}
        if(trace){cout<<"trace R="<<bestR<<" del="<<bestDel<<" t="<<bestT<<" weighted="<<bestWeighted<<" state=";for(Mask e:cur)cout<<e<<',';cout<<" branches=";for(auto x:best){cout<<'[';for(Mask e:x)cout<<e<<',';cout<<']';}cout<<'\n';}
        if(best.empty()){++st.dead;return;}
        for(auto x:best){x.insert(x.end(),cur.begin(),cur.end());dfs(move(x),av);}
    }
    Stats run(){if(!good(W))throw runtime_error("bad witness");Edges av;for(Mask e=1;e<=V;++e)if(pc(e)<=3&&!contains(W,e)){Edges x=W;x.push_back(e);if(good(x))av.push_back(e);}st.candidates=av.size();dfs(W,av);return st;}
};
int main(int argc,char** argv){
    int count;if(!(cin>>count)||count!=61)throw runtime_error("expected 61 canonical profiles");vector<Profile> ps;
    for(int i=0;i<count;++i){Profile p;cin>>p.m>>p.n>>p.S>>p.D;p.W.resize(7);for(Mask& e:p.W)cin>>e;p.rows.resize(p.n);for(int& x:p.rows)cin>>x;
        if(!cin||p.n<1||p.n>12||p.D!=(1u<<(p.n-1))||p.S!=p.D-1)throw runtime_error("invalid profile");
        Edges reconstructed(7);for(int j=0;j<p.n;++j)for(int e=0;e<7;++e)if(p.rows[j]>>e&1)reconstructed[e]|=1u<<j;sort(reconstructed.begin(),reconstructed.end());if(reconstructed!=p.W)throw runtime_error("profile reconstruction");ps.push_back(move(p));}
    int first=argc>1?atoi(argv[1]):1,last=argc>2?atoi(argv[2]):count;bool tr=argc>3&&string(argv[3])=="--trace";
    if(first<1||last>count||last<first)throw runtime_error("range");
    Stats tot;
    for(int i=first;i<=last;++i){Search s(ps[i-1],tr);Stats a=s.run();tot.candidates+=a.candidates;tot.nodes+=a.nodes;tot.dead+=a.dead;tot.critical+=a.critical;tot.minor+=a.minor;tot.weighted+=a.weighted;tot.tests+=a.tests;
        cout<<"PASS "<<i<<" n="<<ps[i-1].n<<" candidates="<<a.candidates<<" nodes="<<a.nodes<<" dead="<<a.dead<<" critical="<<a.critical<<" minor="<<a.minor<<" weighted="<<a.weighted<<" tests="<<a.tests<<'\n'<<flush;}
    cout<<"TOTAL "<<last-first+1<<" candidates="<<tot.candidates<<" nodes="<<tot.nodes<<" dead="<<tot.dead<<" critical="<<tot.critical<<" minor="<<tot.minor<<" weighted="<<tot.weighted<<" tests="<<tot.tests<<'\n';
}
