// Search every possible UD realization of scalar joint-obstruction profiles.
// A fixed short UD set S is extended at ONE uniform length K. Instead of
// enumerating every top subset, branch on a literal SP ambiguity certificate.
// Any UD subset must omit at least one top word used in the certificate.
// On a UD top superset, greedy bounded dyadic subset-sum gives exact min count.
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using U=uint64_t;
using namespace std;
constexpr int K=5,NR=(1<<K)-1,MW=64;
using Profile=array<int,K-1>;
struct Target {int w,cap,opt;};
map<Profile,vector<Target>> targets;
vector<string> words,res;
vector<int> len,rank_,weight;
map<string,int> rid;
vector<array<U,NR>> trans;
vector<vector<U>> start;
U topmask=0;int N,split_at;
uint64_t shortsets=0,shortskip=0,bifixskip=0,topcalls=0,pruned=0,udleaf=0,branch=0,witnesses=0,indiv=0;
int maximum_gap=0;
map<Profile,int> examined;
U reach(U q,const array<U,NR>& adj){U seen=0;while(q){if(q&1)return 1;int i=__builtin_ctzll(q);U bit=U(1)<<i;q^=bit;if(seen&bit)continue;seen|=bit;q|=adj[i]&~seen;}return seen;}
// Returns an exact ambiguity support: mask of TOP codewords in a start/edge
// witness from a proper residual to epsilon. Zero means UD.
U ambiguity(U sm,U tm){
    U full=sm|tm;
    array<U,NR> adj{},support{},pending{};
    U reached=0,q=0;
    for(U mm=full;mm;mm&=mm-1){int i=__builtin_ctzll(mm);for(U nn=mm&(mm-1);nn;nn&=nn-1){int j=__builtin_ctzll(nn);U a=start[i][j];for(;a;a&=a-1){int r=__builtin_ctzll(a);U bit=U(1)<<r;if(!(reached&bit)){reached|=bit;q|=bit;support[r]=((U(1)<<i)|(U(1)<<j))&tm;}}}for(int r=1;r<NR;++r)adj[r]|=trans[i][r];}
    while(q){int r=__builtin_ctzll(q);q&=q-1;if(r==0){assert(support[0]);return support[0];}U a=adj[r]&~reached;for(;a;a&=a-1){int s=__builtin_ctzll(a);U bit=U(1)<<s;U edge=0;for(U mm=full;mm;mm&=mm-1){int i=__builtin_ctzll(mm);if(trans[i][r]&bit){edge=U(1)<<i;break;}}assert(edge);support[s]=support[r]|(edge&tm);reached|=bit;q|=bit;}}
    return 0;
}
array<int,K> cap(U m){array<int,K>a{};for(;m;m&=m-1)++a[rank_[__builtin_ctzll(m)]];return a;}
int mincount(const array<int,K>&a,int w){int n=0;for(int j=K-1;j>=0;--j){int k=min(a[j],w>>j);n+=k;w-=k<<j;}return w?-1:n;}
U construct(U m,int w){U answer=0;for(int j=K-1;j>=0;--j)for(U mm=m;mm&&w>=(1<<j);mm&=mm-1){int i=__builtin_ctzll(mm);if(rank_[i]==j){answer|=U(1)<<i;w-=1<<j;}}assert(w==0);return answer;}
void print_words(U m){for(;m;m&=m-1)cout<<" "<<words[__builtin_ctzll(m)];}
void search_top(U sm,U tm,int n,int ordinary,const Profile&W,const vector<Target>&ts,unordered_set<U>&seen){
    ++topcalls;
    if(!seen.insert(tm).second)return;
    auto a=cap(tm);
    vector<pair<Target,int>> possible;
    for(const Target&t:ts){int m=mincount(a,t.w);if(m<0||m>t.cap-n||ordinary+m>=(1<<K))continue;possible.emplace_back(t,m);}
    if(possible.empty()){++pruned;return;}
    U H=ambiguity(sm,tm);
    if(!H){++udleaf;
        for(auto&[t,m]:possible){U tm2=construct(tm,t.w);assert(!ambiguity(sm,tm2));++witnesses;
            int gap=t.opt<0?1000000:t.opt-(n+m+1);maximum_gap=max(maximum_gap,gap);
            cout<<"WITNESS";for(int v:W)cout<<" "<<v;cout<<" "<<t.w<<" n="<<n+m<<" opt="<<t.opt;print_words(sm|tm2);cout<<"\n";
        }
        return;
    }
    ++branch;
    for(U h=H;h;h&=h-1)search_top(sm,tm&~(h&-h),n,ordinary,W,ts,seen);
}
bool bifix(U sm){for(U mm=sm;mm;mm&=mm-1){int i=__builtin_ctzll(mm);auto w=words[i];for(U nn=mm&(mm-1);nn;nn&=nn-1){int j=__builtin_ctzll(nn);auto v=words[j];if(w.size()>v.size())swap(w,v);if(w.size()==v.size())continue;if(v.rfind(w,0)==0||v.compare(v.size()-w.size(),w.size(),w)==0)return false;w=words[i];}}return true;}
void handle(U sm,int n,int ordinary,const Profile&W,U starts,const array<U,NR>&adj){
    ++shortsets;
    auto it=targets.find(W);if(it==targets.end()){++shortskip;return;}
    if(bifix(sm)){++bifixskip;return;}
    auto& ts=it->second;bool poss=false;for(auto&t:ts)if(t.cap>n){poss=true;break;}if(!poss){++shortskip;return;}
    ++examined[W];
    U tm=0;
    for(int i=split_at;i<N;++i){U q=starts;for(U m=sm;m;m&=m-1)q|=start[i][__builtin_ctzll(m)];auto a=adj;for(int r=1;r<NR;++r)a[r]|=trans[i][r];++indiv;if(!(reach(q,a)&1))tm|=U(1)<<i;}
    unordered_set<U> seen;search_top(sm,tm,n,ordinary,W,ts,seen);
}
void dfs(int next,U sm,int n,int ordinary,U starts,const array<U,NR>&adj,Profile&W){
    handle(sm,n,ordinary,W,starts,adj);
    for(int i=next;i<split_at;++i){U q=starts;for(U m=sm;m;m&=m-1)q|=start[i][__builtin_ctzll(m)];auto a=adj;for(int r=1;r<NR;++r)a[r]|=trans[i][r];if(reach(q,a)&1)continue;
        W[len[i]-1]+=weight[i];dfs(i+1,sm|(U(1)<<i),n+1,ordinary+(1<<(K-len[i])),q,a,W);W[len[i]-1]-=weight[i];
    }
}
int main(int argc,char**argv){
    assert(argc==2);ifstream in(argv[1]);Profile W{};int w,n,opt;uint64_t nt=0;
    while(in>>W[0]>>W[1]>>W[2]>>W[3]>>w>>n>>opt){if(w==0)continue;targets[W].push_back({w,opt<0?1000000:opt-2,opt});++nt;}
    for(int k=0;k<K;++k)for(int m=0;m<(1<<k);++m){string s(k,'a');for(int j=0;j<k;++j)if(m>>j&1)s[j]='b';rid[s]=res.size();res.push_back(s);}
    for(int k=1;k<=K;++k){if(k==K)split_at=words.size();for(int m=1;m<(1<<k);++m){string s(k,'a');for(int j=0;j<k;++j)if(m>>j&1)s[j]='b';words.push_back(s);len.push_back(k);rank_.push_back(k-__builtin_popcount(m));weight.push_back(1<<rank_.back());}}
    N=words.size();assert(N<=64);trans.resize(N);start.assign(N,vector<U>(N,0));
    for(int i=0;i<N;++i){auto w=words[i];for(int j=0;j<N;++j)if(i!=j){auto v=words[j];if(w.rfind(v,0)==0)start[i][j]|=U(1)<<rid.at(w.substr(v.size()));if(v.rfind(w,0)==0)start[i][j]|=U(1)<<rid.at(v.substr(w.size()));}for(int j=1;j<NR;++j){auto r=res[j];if(w.rfind(r,0)==0)trans[i][j]|=U(1)<<rid.at(w.substr(r.size()));if(r.rfind(w,0)==0)trans[i][j]|=U(1)<<rid.at(r.substr(w.size()));}}
    array<U,NR>adj{};W={};dfs(0,0,0,0,0,adj,W);
    cerr<<"targets="<<nt<<" short profiles="<<targets.size()<<" shortsets="<<shortsets<<" skipped="<<shortskip<<" bifixskip="<<bifixskip<<" examined short profiles="<<examined.size()<<" top calls="<<topcalls<<" pruned="<<pruned<<" UDleaf="<<udleaf<<" branches="<<branch<<" witnesses="<<witnesses<<" indiv="<<indiv<<" maximum gap="<<maximum_gap<<"\n";
}
