// Enumerate unlabeled six-point complexes and Q3.10 counterexamples at s=3.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint64_t;
std::vector<U> complexes(int n){if(n==0)return{0,1};auto p=complexes(n-1);std::vector<U>ans;for(U a:p)for(U b:p)if((b&~a)==0)ans.push_back(a|(b<<(1<<(n-1))));return ans;}
struct Perm{std::array<int,64> m{};std::array<std::array<U,256>,8> table{};U apply(U h)const{U r=0;for(int i=0;i<8;++i)r|=table[i][(h>>(8*i))&255];return r;}};
std::vector<Perm> perms(){std::array<int,6> p{0,1,2,3,4,5};std::vector<Perm> P;P.reserve(720);do{Perm u;for(int a=0;a<64;++a)for(int i=0;i<6;++i)if(a>>i&1)u.m[a]|=1<<p[i];for(int i=0;i<8;++i)for(int j=0;j<256;++j)for(int k=0;k<8;++k)if(j>>k&1)u.table[i][j]|=U(1)<<u.m[8*i+k];P.push_back(std::move(u));}while(std::next_permutation(p.begin(),p.end()));return P;}
struct Orbit{U H;int orbit;std::vector<int> aut;};
std::vector<Orbit> orbits(const std::vector<Perm>&P){auto all=complexes(6);assert(all.size()==7828354);std::sort(all.begin(),all.end());assert(std::adjacent_find(all.begin(),all.end())==all.end());std::vector<bool>seen(all.size());std::vector<Orbit>R;uint64_t covered=0;for(size_t i=0;i<all.size();++i){if(seen[i]||!(all[i]&1))continue;U H=all[i];Orbit o{H,0,{}};for(int j=0;j<int(P.size());++j){U x=P[j].apply(H);assert(x>=H);if(x==H)o.aut.push_back(j);size_t k=std::lower_bound(all.begin(),all.end(),x)-all.begin();assert(k<all.size()&&all[k]==x);if(!seen[k]){seen[k]=true;++o.orbit;}}assert(o.orbit*o.aut.size()==720);covered+=o.orbit;R.push_back(std::move(o));}assert(covered==all.size()-1);std::cerr<<"nonvoid orbits="<<R.size()<<"\n";return R;}
struct Record{U zero=0,one=0,two=0;bool feas=false;};
int main(){const int N=64,M=4096;auto P=perms();auto R=orbits(P);std::cerr<<"orbits="<<R.size()<<"\n";std::array<int,64> code{};std::array<U,64> sub{};std::vector<int>positive;for(int a=0;a<N;++a){for(int i=0;i<6;++i)if(a>>i&1)code[a]+=1<<(2*i);for(int q=1;q<N-1;++q)if((q&a)==q)sub[a]|=U(1)<<q;}for(int d=0;d<M;++d){bool pos=true;for(int i=0;i<6;++i)pos&=((d>>(2*i))&3)>0;if(pos)positive.push_back(d);}
uint64_t pair_count=0,triples=0,labeled=0,labeled_pairs=0,Ibad=0,Jbad=0,midcount=0,ex_count=0,ex_ideals=0,ex_labeled=0;std::array<uint64_t,7>qsize{};
for(auto &o:R){U H=o.H;U allowed=H&~U(1)&~(U(1)<<63);labeled+=o.orbit;labeled_pairs+=uint64_t(o.orbit)*__builtin_popcountll(allowed);if(!allowed)continue;U canonical=0;for(int q=1;q<N-1;++q)if(allowed>>q&1){bool ismin=true;for(int j:o.aut)if(P[j].m[q]<q){ismin=false;break;}if(ismin)canonical|=U(1)<<q;}
pair_count+=__builtin_popcountll(canonical);std::vector<int>S;for(int a=0;a<N;++a)if(H>>a&1)S.push_back(a);std::vector<Record>F(M);for(size_t i=0;i<S.size();++i)for(size_t j=i;j<S.size();++j)for(size_t k=j;k<S.size();++k){int a=S[i],b=S[j],c=S[k],d=code[a]+code[b]+code[c];U p=sub[a],q=sub[b],r=sub[c];auto&v=F[d];v.feas=true;v.zero|=~(p|q|r)&canonical;v.one|=~((p&q)|(p&r)|(q&r))&canonical;v.two|=~(p&q&r)&canonical;++triples;}
bool Imax=false;U Jmax=0,mid=0;std::array<int,64> nw{},first{};for(int d:positive){bool Iall=true;U Jall=canonical,Mall=canonical;for(int i=0;i<6;++i){auto&v=F[d-(1<<(2*i))];Iall&=v.feas;Jall&=v.zero;Mall&=v.one;}if(Iall&&!F[d].feas)Imax=true;Jmax|=Jall&~F[d].zero;U z=Mall&F[d].two&~F[d].one;mid|=z;while(z){int q=__builtin_ctzll(z);if(!nw[q])first[q]=d;++nw[q];z&=z-1;}}
Ibad+=Imax;Jbad+=__builtin_popcountll(Jmax);midcount+=__builtin_popcountll(mid);U eligible=Imax?0:mid&~Jmax;if(eligible)++ex_ideals;while(eligible){int q=__builtin_ctzll(eligible);eligible&=eligible-1;++ex_count;++qsize[__builtin_popcount(q)];int stabilizer=0;for(int j:o.aut)stabilizer+=P[j].m[q]==q;assert(720%stabilizer==0);ex_labeled+=720/stabilizer;std::cout<<"EX H="<<H<<" q="<<q<<" witnesses="<<nw[q]<<" first="<<first[q]<<" pair_orbit="<<720/stabilizer<<"\n";}
}
std::cerr<<"labeled="<<labeled<<" labeled_pairs="<<labeled_pairs<<" pair_orbits="<<pair_count<<" triples="<<triples<<" Imax="<<Ibad<<" Jmax="<<Jbad<<" middle="<<midcount<<" example_I_orbits="<<ex_ideals<<" example_pair_orbits="<<ex_count<<" example_labeled="<<ex_labeled<<" q_sizes=";for(auto x:qsize)std::cerr<<x<<",";std::cerr<<"\n";}
