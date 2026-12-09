// A necessary-condition certificate: no universal P3 draft has length >=35.
// It uses only two SUMMED directed defects, not four directed defects.
// Build: c++ -O3 -std=c++17 upper34_pair_budget_agent45.cpp -o upper34
// Run:   ./upper34
// Source: arXiv:2611.41596v1 and arXiv:2612.02800v1; see companion manuscript.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <map>
#include <stdexcept>
#include <utility>
#include <vector>

using Counts = std::array<int,3>;
using Key = std::array<int,7>; // a,b,c,u12,u21,u23,u32
using Budget = std::array<int,2>; // delta12+delta21, delta23+delta32
using Layer = std::map<Key,std::vector<Budget>>;
static bool target[70][70][70], extendible[70][70][70];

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
bool dominates(const Budget& x,const Budget& y) {
    return x[0]<=y[0] && x[1]<=y[1];
}
void insert_pareto(std::vector<Budget>& values,Budget z) {
    for(const Budget& x:values) if(dominates(x,z)) return;
    values.erase(std::remove_if(values.begin(),values.end(),
        [&](const Budget& x){return dominates(z,x);}),values.end());
    values.push_back(z);
}

int main() {
    // The published all-n bound gives m<=356. Check every positive count triple.
    // Relabel the two leaves once so that final a<=c. Partial counts are unrestricted.
    std::vector<Counts> targets;
    std::uint64_t count_triples_checked=0;
    int maximal_count_length=0;
    for(int m=4;m<=356;++m) for(int a=1;2*a<m;++a) for(int b=1;b<=m-2*a;++b) {
        const int c=m-a-b;
        ++count_triples_checked;
        if(!edge_passes(a,b,m) || !edge_passes(b,c,m) || !terminal_passes(a,b,c)) continue;
        maximal_count_length=std::max(maximal_count_length,m);
        if(m>=35) targets.push_back({a,b,c});
    }
    if(maximal_count_length!=69 || targets.size()!=685) throw std::runtime_error("unexpected count-filter result");
    for(const Counts& t:targets) {
        target[t[0]][t[1]][t[2]]=true;
        for(int a=0;a<=t[0];++a) for(int b=0;b<=t[1];++b) for(int c=0;c<=t[2];++c)
            extendible[a][b][c]=true;
    }

    Layer layer;
    layer[Key{}].push_back({0,0});
    std::uint64_t peak_vectors=1, considered=0, rejected_count=0, rejected_budget=0;
    std::uint64_t digest=14695981039346656037ULL;
    auto hash_int=[&](int v){
        std::uint64_t x=static_cast<std::uint64_t>(static_cast<std::int64_t>(v));
        for(int j=0;j<8;++j){digest^=x&255U;digest*=1099511628211ULL;x>>=8;}
    };
    int last_nonempty=0;
    std::cout<<"{\"target_triples\":"<<targets.size()
             <<",\"count_triples_checked\":"<<count_triples_checked
             <<",\"count_filter_maximum\":"<<maximal_count_length<<",\"layers\":[\n";
    for(int k=1;k<=69;++k) {
        Layer next;
        for(const auto& item:layer) for(int ch=0;ch<3;++ch) {
            const Key& old=item.first;
            const bool seen=old[ch]>0;
            Key key=old;
            ++key[ch];
            considered+=item.second.size();
            if(!extendible[key[0]][key[1]][key[2]]) {
                rejected_count+=item.second.size(); continue;
            }
            Budget increment{0,0};
            if(ch==0) {
                increment={seen?0:-k,old[5]+old[6]};
                key[3]=std::max(0,old[3]-1); if(seen) ++key[4];
            } else if(ch==1) {
                increment={seen?0:-k,seen?0:-k};
                if(seen){++key[3];++key[6];}
                key[4]=std::max(0,old[4]-1); key[5]=std::max(0,old[5]-1);
            } else {
                increment={old[3]+old[4],seen?0:-k};
                key[6]=std::max(0,old[6]-1); if(seen) ++key[5];
            }
            for(const Budget& old_budget:item.second) {
                Budget budget{old_budget[0]+increment[0],old_budget[1]+increment[1]};
                // Before both endpoints have been seen, a first endpoint may lower the sum.
                if((key[0]&&key[1]&&budget[0]>0) || (key[1]&&key[2]&&budget[1]>0)) {
                    ++rejected_budget; continue;
                }
                insert_pareto(next[key],budget);
            }
        }
        layer.swap(next);
        std::uint64_t vectors=0,target_vectors=0;
        for(auto& item:layer) {
            const Key& key=item.first;
            auto& values=item.second;
            vectors+=values.size();
            if(target[key[0]][key[1]][key[2]]) target_vectors+=values.size();
            std::sort(values.begin(),values.end());
            for(const Budget& value:values) {
                hash_int(k);
                for(int x:key) hash_int(x);
                for(int x:value) hash_int(x);
            }
        }
        peak_vectors=std::max(peak_vectors,vectors);
        if(vectors) last_nonempty=k;
        std::cout<<(k==1?"":",\n")<<"{\"depth\":"<<k<<",\"groups\":"<<layer.size()
                 <<",\"vectors\":"<<vectors<<",\"target_vectors\":"<<target_vectors<<"}";
        if(target_vectors) throw std::runtime_error("upper34 certificate failed: target survived");
    }
    std::cout<<"\n],\"peak_vectors\":"<<peak_vectors<<",\"last_nonempty_depth\":"<<last_nonempty
             <<",\"transitions_considered\":"<<considered<<",\"transitions_rejected_count\":"<<rejected_count
             <<",\"transitions_rejected_budget\":"<<rejected_budget<<",\"frontier_digest_fnv1a64\":\""
             <<std::hex<<std::setw(16)<<std::setfill('0')<<digest<<std::dec<<"\",\"result\":\"m<=34\"}\n";
}
