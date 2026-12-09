#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <string>
#include <utility>
#include <vector>
// Exactly the epsilon-free multigraph and synchronized square of the proof.
// A vector entry is one distinct edge, even if its endpoint is duplicated.
inline bool phase_functional(const std::vector<std::string>&C,int m,bool reverse=false){
 struct Word{std::string core;int l,r;};
 std::vector<Word> W;std::vector<int> tails;int maxl=0,maxr=0;
 for(auto w:C){if(reverse)std::reverse(w.begin(),w.end());size_t l=w.find_first_of('a');if(l==std::string::npos)continue;int r=int(w.size()-1-w.find_last_of('a'));maxl=std::max(maxl,int(l));maxr=std::max(maxr,r);tails.push_back(r);W.push_back({w.substr(l,w.size()-l-r),int(l),r});}
 if(W.empty())return true;assert(m>=1);
 std::sort(tails.begin(),tails.end());tails.erase(std::unique(tails.begin(),tails.end()),tails.end());
 int T=1+maxl+maxr,G=T+m,ngap=int(tails.size())*G;
 std::vector<int> rid(maxr+1,-1);for(int i=0;i<int(tails.size());i++)rid[tails[i]]=i;
 auto gap=[&](int r,int g){assert(rid[r]>=0&&g>=0&&g<G);return rid[r]*G+g;};
 std::vector<std::array<std::vector<int>,2>> edges(ngap);std::vector<uint8_t> accept(ngap,0);
 for(int r:tails)accept[gap(r,0)]=1;
 auto state=[&](){int s=edges.size();edges.emplace_back();accept.push_back(0);return s;};
 std::vector<int> entry;
 for(auto &w:W){int t=gap(w.r,0);for(int i=int(w.core.size())-1;i>=1;i--){int v=state();edges[v][w.core[i]=='b'].push_back(t);t=v;}entry.push_back(t);}
 for(int r:tails)for(int g=0;g<G;g++){
  int s=gap(r,g);edges[s][1].push_back(gap(r,g+1<G?g+1:T));
  for(int k=0;k<int(W.size());k++){int d=r+W[k].l;if(g>=d&&(g-d)%m==0)edges[s][0].push_back(entry[k]);}
 }
 std::vector<int> starts;for(int p=0;p<m;p++){int s=state();starts.push_back(s);for(int k=0;k<int(W.size());k++)if(W[k].l%m==p)edges[s][0].push_back(entry[k]);}
 const int N=edges.size();std::vector<uint8_t> common(N,0),seen(size_t(N)*N,0);std::vector<int> q=starts;std::vector<std::pair<int,int>> pairs;
 for(int s:starts)common[s]=1;
 auto add=[&](int u,int v){if(u==v||(accept[u]&&accept[v]))return false;if(u>v)std::swap(u,v);size_t k=size_t(u)*N+v;if(!seen[k]){seen[k]=1;pairs.emplace_back(u,v);}return true;};
 for(size_t h=0;h<q.size();h++){
  int s=q[h];for(auto &out:edges[s])for(size_t i=0;i<out.size();i++){int u=out[i];if(!common[u]){common[u]=1;q.push_back(u);}for(size_t j=i+1;j<out.size();j++)if(!add(u,out[j]))return false;}
 }
 for(size_t h=0;h<pairs.size();h++){
  int a=pairs[h].first,b=pairs[h].second;for(int k=0;k<2;k++)for(int u:edges[a][k])for(int v:edges[b][k])if(!add(u,v))return false;
 }
 return true;
}
