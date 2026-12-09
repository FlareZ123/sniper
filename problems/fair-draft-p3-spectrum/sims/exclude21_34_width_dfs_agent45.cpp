// No-dominance reverse DFS: exclude every accepted count triple of total 21..34.
// This complements upper34_pair_budget_agent45.cpp. No Pareto DP is used here.
// Build: c++ -O3 -std=c++17 exclude21_34_width_dfs_agent45.cpp -o exclude21_34
// Run: ./exclude21_34 > exclude21_34_width_dfs_agent45.json
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using Counts=std::array<int,3>;
using Defects=std::array<int,4>;
constexpr int own[4]={0,1,1,2}, target[4]={1,0,2,1};
bool edge_passes(long long p,long long q,long long m) {
    const auto lo=std::min(p,q), hi=std::max(p,q);
    if(hi>=lo+2 && (hi-1)*(2*m-2*lo-hi+2)>lo*(2*m-lo+1)) return false;
    return 3*(p+q)*(p+q+1)<=2*m*(m+1)+6*m;
}
bool heavy_leaf_passes(long long heavy,long long other,long long centre,
                       long long terminal,long long length,long long m) {
    return (terminal-2)*(2*length+terminal-1)<=2*length+heavy-2
        && other*(2*(m-centre)-other+1)>=(centre-1)*(2*m-centre+2);
}
bool terminal_passes(int a,int b,int c) {
    const int m=a+b+c, length=a/3+1;
    for(int y=0;y<=std::min({2,b,length});++y) {
        const int cap=y==2?1:(y==1?2:length);
        for(int x=std::max(0,length-y-std::min(c,cap));
            x<=std::min({a,cap,length-y});++x) {
            const int z=length-y-x;
            if(x>=3 && z>=3) continue;
            if(x>=3 && !heavy_leaf_passes(a,c,b,x,length,m)) continue;
            if(z>=3 && !heavy_leaf_passes(c,a,b,z,length,m)) continue;
            return true;
        }
    }
    return false;
}

int M;
Counts total_counts;
std::uint64_t nodes,hits,extensions,pruned_symmetry,pruned_pair,pruned_optimistic;
std::string reverse_word,witness;

void dfs(int k,int seen,Counts left,Defects lift,Defects defect) {
    ++nodes;
    if(k==M) {
        if(*std::max_element(defect.begin(),defect.end())>0) return;
        ++hits;
        if(witness.empty()) {witness=reverse_word;std::reverse(witness.begin(),witness.end());}
        return;
    }
    for(int ch=0;ch<3;++ch) {
        if(left[ch]==0) continue;
        ++extensions;
        // If final leaf counts agree, choose the representative whose last leaf is 1.
        if(total_counts[0]==total_counts[2] && ch==2 && !(seen&1)) {
            ++pruned_symmetry;continue;
        }
        const int nk=k+1, mask=seen|(1<<ch);
        Counts rem=left; --rem[ch];
        Defects nd=defect,nu=lift;
        for(int z=0;z<4;++z) {
            if(ch==own[z]) {
                nd[z]-=nk;nu[z]=std::max(0,lift[z]-1);
            } else if(ch==target[z]) {
                if(seen&(1<<ch)) {nd[z]+=nk;++nu[z];}
            } else nd[z]+=lift[z];
        }
        // After both endpoints occur, pair width u_ij+u_ji never decreases.
        // Every remaining third-party turn therefore costs at least this width.
        if(((mask&3)==3 && nd[0]+nd[1]+(nu[0]+nu[1])*rem[2]>0) || ((mask&6)==6 && nd[2]+nd[3]+(nu[2]+nu[3])*rem[0]>0)) {
            ++pruned_pair;continue;
        }
        bool possible=true;
        for(int z=0;z<4;++z) {
            const int p=rem[own[z]];
            const int q=std::max(0,rem[target[z]]-((mask&(1<<target[z]))?0:1));
            // Every completion has final defect >= this expression.
            const int lower=nd[z]+q*(2*nk+q+1)/2-p*(2*M-p+1)/2;
            if(lower>0) {possible=false;break;}
        }
        if(!possible) {++pruned_optimistic;continue;}
        reverse_word.push_back(char('1'+ch));
        dfs(nk,mask,rem,nu,nd);
        reverse_word.pop_back();
    }
}
int main() {
    std::uint64_t all_nodes=0,all_extensions=0,all_hits=0,all_symmetry=0,all_pair=0,all_optimistic=0;
    int all_targets=0;
    bool first=true;
    std::cout<<"{\"method\":\"reverse DFS with future pair-width bound, no dominance or memoization\",\"triples\":[\n";
    for(M=21;M<=34;++M) for(int a=1;2*a<M;++a) for(int b=1;b<=M-2*a;++b) {
        const int c=M-a-b;
        if(!edge_passes(a,b,M)||!edge_passes(b,c,M)||!terminal_passes(a,b,c)) continue;
        total_counts={a,b,c};
        nodes=hits=extensions=pruned_symmetry=pruned_pair=pruned_optimistic=0;
        witness.clear();reverse_word.clear();
        dfs(0,0,total_counts,Defects{},Defects{});
        all_nodes+=nodes;all_extensions+=extensions;all_hits+=hits;
        all_symmetry+=pruned_symmetry;all_pair+=pruned_pair;all_optimistic+=pruned_optimistic;
        ++all_targets;
        std::cout<<(first?"":",\n")<<"{\"m\":"<<M<<",\"counts\":["<<a<<','<<b<<','<<c
                 <<"],\"nodes\":"<<nodes<<",\"extensions\":"<<extensions
                 <<",\"pruned_symmetry\":"<<pruned_symmetry<<",\"pruned_pair\":"<<pruned_pair
                 <<",\"pruned_optimistic\":"<<pruned_optimistic<<",\"universal_words\":"<<hits<<"}";
        first=false;
        if(hits) {std::cerr<<"unexpected universal word "<<witness<<'\n';throw std::runtime_error("exclusion failed");}
    }
    if(all_targets!=235) throw std::runtime_error("unexpected target count");
    std::cout<<"\n],\"target_triples\":"<<all_targets<<",\"nodes\":"<<all_nodes
             <<",\"extensions\":"<<all_extensions<<",\"pruned_symmetry\":"<<all_symmetry
             <<",\"pruned_pair\":"<<all_pair<<",\"pruned_optimistic\":"<<all_optimistic
             <<",\"universal_words\":"<<all_hits<<",\"result\":\"excluded 21..34\"}\n";
}
