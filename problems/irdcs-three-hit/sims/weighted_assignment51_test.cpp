#include "weighted_assignment51.hpp"
#include <iostream>
#include <random>
using namespace assign51;
int main(){
    Graph fixture={{{0,0},{1,1},{2,1}},{{0,0},{1,1},{2,1}},{{0,1},{1,0},{2,0}}};
    auto f=solve(fixture);assert(f.ok&&f.cost==1);
    std::mt19937_64 rng(510405);
    int checked=0;
    for(int n=1;n<=8;++n)for(int trial=0;trial<80;++trial){
        Graph g(n);std::vector<std::vector<I>> c(n,std::vector<I>(n,INF));
        for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(rng()%5){
            I v=rng()%19;g[i].push_back({j,v});c[i][j]=v;
            if(rng()%7==0)g[i].push_back({j,v+1});
        }
        std::vector<int> p(n);std::iota(p.begin(),p.end(),0);I best=INF;
        do{I s=0;for(int i=0;i<n;++i){if(c[i][p[i]]==INF){s=INF;break;}s+=c[i][p[i]];}best=std::min(best,s);}
        while(std::next_permutation(p.begin(),p.end()));
        auto a=solve(g);assert(a.ok==(best<INF));if(a.ok)assert(a.cost==best);
        ++checked;
    }
    for(int c=0;c<1000;++c)for(int k=1;k<=9;++k){I s=0;for(int j=0;j<k;++j)s+=split(c,k,j);assert(s==c);}
    std::cout<<"checked "<<checked<<" exact exhaustive assignment instances, cost split and strict fixture\n";
}
