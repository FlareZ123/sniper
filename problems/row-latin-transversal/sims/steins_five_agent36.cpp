// Exact blocked-packing census for five exceptional rows at n=8,9.
// Build: g++ -std=c++20 -O3 -Wall -Wextra steins_five.cpp -o steins_five
// Run: ./steins_five  (or: ./steins_five N F, e.g. ./steins_five 8 2)
// No randomized steps, no external libraries, no limits on candidate search.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;

template<int N,int F> struct Census {
    static constexpr int K=5,R=K-F,ALL=(1<<N)-1,FM=(1<<F)-1,SM=ALL^FM;
    using Perm=array<int,N>;
    using Rows=array<int,N>;
    using Pack=array<int,F>;
    using Residual=array<Perm,R>;
    using Lists=array<vector<Perm>,F>;
    using Adj=vector<vector<int>>;
    uint64_t tuples=0,scenarios=0,one_closed=0,pair_closed=0,clique_closed=0,
             final_closed=0,full_candidates=0,total_pairs=0;
    size_t max_list=0;
    static int pc(unsigned m){return popcount(m);}
    static int low(int m){return countr_zero((unsigned)m);}
    static int image(Perm const&p,int mask){int r=0;for(int i=0;i<N;i++)if(mask>>i&1)r|=1<<p[i];return r;}
    static int preimage(Perm const&p,int mask){int r=0;for(int i=0;i<N;i++)if(mask>>p[i]&1)r|=1<<i;return r;}
    static void forbid(Rows&r,int tails,int heads){for(int i=0;i<N;i++)if(tails>>i&1)r[i]&=~heads;}

    // Exact conjugacy invariant under relabeling preserving the packed set.
    static string canon(Perm const& p){
        int seen=0;vector<string> cycles;
        for(int i=0;i<N;i++)if(!(seen>>i&1)){
            string c;for(int j=i;!(seen>>j&1);j=p[j]){seen|=1<<j;c+=j<F?'1':'0';}
            string mn=c;for(int k=1;k<(int)c.size();k++)mn=min(mn,c.substr(k)+c.substr(0,k));
            cycles.push_back(mn);
        }
        sort(cycles.begin(),cycles.end());string s;for(auto&c:cycles)s+=c+"/";return s;
    }
    static vector<Perm> enumerate(Rows const&r){
        array<int,N> order; iota(order.begin(),order.end(),0);
        stable_sort(order.begin(),order.end(),[&](int a,int b){return pc(r[a])<pc(r[b]);});
        vector<Perm> out;Perm p{};
        auto go=[&](auto&&self,int t,int used)->void{
            if(t==N){out.push_back(p);return;}
            int i=order[t],opts=r[i]&~used;
            while(opts){int j=low(opts);opts&=opts-1;p[i]=j;self(self,t+1,used|1<<j);}
        };go(go,0,0);return out;
    }
    static bool blocked(Residual const&ps){
        array<int,R> order;iota(order.begin(),order.end(),0);
        do{for(int start=F;start<N;start++){
            int v=start;bool hit=false;
            for(int i:order){v=ps[i][v];if(v<F){hit=true;break;}}
            if(!hit)return false;
        }}while(next_permutation(order.begin(),order.end()));return true;
    }
    static vector<Perm> second(Perm const&p){
        Rows r;r.fill(ALL);
        if constexpr(R==2){
            // No P,Q or Q,P walk wholly outside F.
            forbid(r,image(p,SM)&SM,SM);forbid(r,SM,preimage(p,SM)&SM);
        }else if constexpr(R==3){
            // Saturation: all one- and two-letter rainbow words avoid F->F.
            forbid(r,FM|image(p,FM),FM);forbid(r,FM,preimage(p,FM));
        }
        return enumerate(r);
    }
    static vector<Perm> third(Perm const&p,Perm const&q){
        Rows r;r.fill(ALL);
        int pf=image(p,FM),qf=image(q,FM),pb=preimage(p,FM),qb=preimage(q,FM);
        // Every word containing the third color exactly once, with up to
        // two other distinct colors before/after it, must avoid F->F.
        forbid(r,FM|pf|qf|image(p,qf)|image(q,pf),FM);
        forbid(r,FM,pb|qb|preimage(p,qb)|preimage(q,pb));
        forbid(r,pf,qb);forbid(r,qf,pb);
        return enumerate(r);
    }

    // Four arcs with distinct tails and heads have been fixed. Mark every
    // fifth arc with new tail/head and total support at most six.
    static void markgood(Rows&good,int tm,int hm){
        int v=tm|hm,rem=6-pc(v);if(rem<0)return;
        for(int a=0;a<N;a++)if(!(tm>>a&1)){
            int allow=0;
            if(rem>=2||(rem==1&&(v>>a&1)))allow=ALL^hm;
            else if(rem==1)allow=(v|1<<a)&~hm;
            else if(v>>a&1)allow=v&~hm;
            good[a]|=allow;
        }
    }
    static void extend(Residual const&ps,int d,int tm,int hm,Rows&good){
        if(pc(tm|hm)>6)return;
        if(d==R){markgood(good,tm,hm);return;}
        auto&p=ps[d];for(int i=0;i<N;i++)if(!(tm>>i&1)&&!(hm>>p[i]&1))
            extend(ps,d+1,tm|1<<i,hm|1<<p[i],good);
    }
    static Rows onebad(Residual const&ps,Pack const&g,int free){
        int tm=0,hm=0;for(int i=0;i<F;i++)if(i!=free){tm|=1<<i;hm|=1<<g[i];}
        Rows good{};extend(ps,0,tm,hm,good);
        Rows bad;for(int i=0;i<N;i++)bad[i]=ALL^good[i];
        bad[free]&=1<<g[free];for(int i=0;i<N;i++)if(i!=free)bad[i]&=~(1<<g[free]);
        return bad;
    }
    // Candidate permutations a,b are incompatible iff they allow a valid
    // full choice with all other packed colors kept at their known arcs.
    static Adj compatibility(Residual const&ps,Pack const&g,int a,int b,Lists const&lists){
        int tm=0,hm=0;for(int i=0;i<F;i++)if(i!=a&&i!=b){tm|=1<<i;hm|=1<<g[i];}
        array<array<Rows,N>,N> good{};
        for(int i=0;i<N;i++)if(!(tm>>i&1))for(int j=0;j<N;j++)if(!(hm>>j&1))
            extend(ps,0,tm|1<<i,hm|1<<j,good[i][j]);
        Adj adj(lists[a].size());
        for(size_t u=0;u<lists[a].size();u++){
            Rows prohibited{};for(int i=0;i<N;i++)for(int j=0;j<N;j++)prohibited[j]|=good[i][lists[a][u][i]][j];
            for(size_t v=0;v<lists[b].size();v++){
                bool works=false;for(int j=0;j<N;j++)if(prohibited[j]>>lists[b][v][j]&1){works=true;break;}
                if(!works)adj[u].push_back((int)v);
            }
        }return adj;
    }
    static bool full(Residual const&ps,array<Perm,F>const&h){
        array<Perm,K> p;copy(ps.begin(),ps.end(),p.begin());copy(h.begin(),h.end(),p.begin()+R);
        // Independent, direct search of every ordered choice of five cells.
        // Prune only repeated column/symbol and excessive support, both hereditary.
        auto go=[&](auto&&self,int d,int tm,int hm)->bool{
            if(pc(tm|hm)>6)return false;
            if(d==K)return true;
            for(int i=0;i<N;i++)if(!(tm>>i&1)&&!(hm>>p[d][i]&1))
                if(self(self,d+1,tm|1<<i,hm|1<<p[d][i]))return true;
            return false;
        };return go(go,0,0,0);
    }
    void scenario(Residual const&ps,Pack const&g){
        scenarios++;Lists lists;
        for(int i=0;i<F;i++){
            lists[i]=enumerate(onebad(ps,g,i));max_list=max(max_list,lists[i].size());
            if(lists[i].empty()){one_closed++;return;}
        }
        array<array<Adj,F>,F> adj;
        for(int a=0;a<F;a++)for(int b=a+1;b<F;b++){
            adj[a][b]=compatibility(ps,g,a,b,lists);size_t edges=0;for(auto&v:adj[a][b])edges+=v.size();total_pairs+=edges;
            if(!edges){pair_closed++;return;}
        }
        array<int,F> chosen{};array<Perm,F> h;uint64_t local=0;
        auto cliques=[&](auto&&self,int d,vector<int>const&domain)->void{
            if(d==F){
                local++;full_candidates++;
                for(int i=0;i<F;i++)h[i]=lists[i][chosen[i]];
                if(!full(ps,h))throw runtime_error("COUNTEREXAMPLE to five-exception theorem");
                return;
            }
            for(int v:domain){
                chosen[d]=v;
                if(d+1==F){self(self,F,{});continue;}
                vector<int> next=adj[0][d+1][chosen[0]];
                for(int i=1;i<=d&&!next.empty();i++){
                    vector<int> a;set_intersection(next.begin(),next.end(),adj[i][d+1][chosen[i]].begin(),adj[i][d+1][chosen[i]].end(),back_inserter(a));next.swap(a);
                }
                if(!next.empty())self(self,d+1,next);
            }
        };
        vector<int> d0(lists[0].size());iota(d0.begin(),d0.end(),0);cliques(cliques,0,d0);
        if(!local)clique_closed++;else final_closed++;
    }
    void tuple(Residual const&ps){
        // Assert the generated tuples really are blocked, independently of
        // the generator's subset restrictions. Extra tuples would also be safe
        // to test, but unexpected output would indicate a generator error.
        if(!blocked(ps))throw runtime_error("generated nonblocked tuple");
        tuples++;Pack g;iota(g.begin(),g.end(),0);do{scenario(ps,g);}while(next_permutation(g.begin(),g.end()));
    }
    void run(){
        Perm p;iota(p.begin(),p.end(),0);map<string,Perm> reps;
        do{
            int e=pc(image(p,FM)&FM);bool eligible;
            if constexpr(R==2)eligible=e<= (N-F)-2*(N-2*F);
            else eligible=e==0;
            if(eligible)reps.try_emplace(canon(p),p);
        }while(next_permutation(p.begin(),p.end()));
        cout<<"n="<<N<<" f="<<F<<" first_orbits="<<reps.size()<<endl;
        int ip=0;
        for(auto&[key,p]:reps){
            if constexpr(R==1)tuple({p});
            if constexpr(R==2)for(auto&q:second(p))tuple({p,q});
            if constexpr(R==3)for(auto&q:second(p))for(auto&r:third(p,q))tuple({p,q,r});
            if(++ip%10==0)cout<<"  first="<<ip<<" tuples="<<tuples<<" scenarios="<<scenarios<<" one="<<one_closed<<" pair="<<pair_closed<<" clique="<<clique_closed<<" full="<<final_closed<<" candidates="<<full_candidates<<endl;
        }
        if(scenarios!=one_closed+pair_closed+clique_closed+final_closed)throw runtime_error("incomplete classification");
        cout<<"PASS n="<<N<<" f="<<F<<" tuples="<<tuples<<" scenarios="<<scenarios<<" one="<<one_closed<<" pair="<<pair_closed<<" clique="<<clique_closed<<" full="<<final_closed<<" candidates="<<full_candidates<<" max_list="<<max_list<<" compatible_pairs_seen="<<total_pairs<<endl;
    }
};
int main(int argc,char**argv){
    try{
        int n=0,f=0;if(argc==3){n=atoi(argv[1]);f=atoi(argv[2]);}else if(argc!=1)throw runtime_error("usage: steins_five [N F]");
        bool ran=false;
        if(!n||(n==8&&f==2)){Census<8,2>{}.run();ran=true;}
        if(!n||(n==8&&f==3)){Census<8,3>{}.run();ran=true;}
        if(!n||(n==8&&f==4)){Census<8,4>{}.run();ran=true;}
        if(!n||(n==9&&f==3)){Census<9,3>{}.run();ran=true;}
        if(!ran)throw runtime_error("unsupported case");
    }catch(exception const&e){cerr<<e.what()<<endl;return 1;}
}
