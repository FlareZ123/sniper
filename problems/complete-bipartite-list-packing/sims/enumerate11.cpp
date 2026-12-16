#include "terminal11.hpp"
#include <queue>
#include <memory>
using Parent=Key;
void save(const vector<Key>&v,const string&name){ofstream f(name,ios::binary);uint64_t n=v.size();f.write((char*)&n,8);f.write((char*)v.data(),sizeof(Key)*n);assert(f.good());}
vector<Key> load(const string&name){ifstream f(name,ios::binary);assert(f);uint64_t n;f.read((char*)&n,8);vector<Key>v(n);f.read((char*)v.data(),sizeof(Key)*n);assert(f.good());return v;}
string parentpath(int q){return workdir()+"/parents-q"+to_string(q)+".bin";}
string badpath(int q){return workdir()+"/bad-q"+to_string(q)+".bin";}
struct Reader{ifstream f;vector<Key>buf;size_t i=0;uint64_t left=0;Reader(const string&name):f(name,ios::binary){assert(f);f.read((char*)&left,8);assert(f.good());}bool next(Key&x){if(i==buf.size()){if(!left)return false;size_t m=min<uint64_t>(left,65536);buf.resize(m);f.read((char*)buf.data(),sizeof(Key)*m);assert(f.good());left-=m;i=0;}x=buf[i++];return true;}};
uint64_t merge_runs(const vector<string>&files,const string&out){vector<unique_ptr<Reader>>r;priority_queue<pair<Key,size_t>,vector<pair<Key,size_t>>,greater<pair<Key,size_t>>>heap;for(const auto&s:files){r.emplace_back(new Reader(s));Key x;if(r.back()->next(x))heap.push({x,r.size()-1});}ofstream f(out,ios::binary);uint64_t count=0;f.write((char*)&count,8);vector<Key>buf;buf.reserve(65536);Key last=0;bool had=false;while(!heap.empty()){auto[x,j]=heap.top();heap.pop();if(!had||x!=last){count++;buf.push_back(x);last=x;had=true;if(buf.size()==65536){f.write((char*)buf.data(),sizeof(Key)*buf.size());buf.clear();}}if(r[j]->next(x))heap.push({x,j});}f.write((char*)buf.data(),sizeof(Key)*buf.size());f.seekp(0);f.write((char*)&count,8);assert(f.good());f.close();for(auto&s:files)assert(remove(s.c_str())==0);return count;}
int main(int argc,char**argv){init_choose();init_absent();int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):Q;size_t batch=argc>3?strtoull(argv[3],nullptr,10):100000;assert(start>=0&&start<=end&&end<=Q&&batch);if(start==0){save({0},parentpath(0));assert(classify(Profile(Rows{}))==2);save({},badpath(0));}
 vector<int> masks[D+1];for(int m=1;m<(1<<D);m++){int n=__builtin_popcount(m);if(n>=2)masks[n].push_back(m);}
 for(int q=start+1;q<=end;q++){
   auto begin=chrono::steady_clock::now();int threads=omp_get_max_threads();vector<Key>badall;uint64_t cand=0,extend=0,ct[5]{},processed=0;vector<string>runs;ifstream input(parentpath(q-1),ios::binary);assert(input);uint64_t parentcount;input.read((char*)&parentcount,8);assert(input.good());
   while(processed<parentcount){size_t n=min<uint64_t>(batch,parentcount-processed);vector<Parent>prev(n);input.read((char*)prev.data(),sizeof(Key)*n);assert(input.good());vector<vector<Parent>>parts(threads);vector<vector<Key>>bad(threads);vector<array<uint64_t,5>>cts(threads);uint64_t bcand=0,bextend=0;
#pragma omp parallel for schedule(dynamic,128) reduction(+:bcand,bextend)
   for(size_t z=0;z<prev.size();z++){
     Rows a=unpack(prev[z]);Profile p(a);assert(p.q==q-1);int cost=p.P,mindeg=2;for(int j=0;j<p.q;j++)mindeg=max(mindeg,__builtin_popcount(p.c[j]));assert(cost+mindeg/2<D);int eq=0;for(int i=1;i<D;i++)if(a[i]==a[i-1])eq|=1<<i;
     int th=omp_get_thread_num();auto&out=parts[th];auto&bd=bad[th];auto&cth=cts[th];
     if(q==Q){TerminalBound bound(p);if(bound.all){uint64_t nchild=terminal_child_count(a,mindeg);cth[1]+=nchild;bcand+=nchild;continue;}
       for(int r=mindeg;r<=3;r++)for(int m:masks[r]){if((m&~(m<<1)&eq)!=0)continue;int result=1;if(!bound.accepts(m,r)){Profile ch=p;ch.q++;ch.P++;ch.c[q-1]=m;for(int z=m;z;z&=z-1){int i=__builtin_ctz(z);ch.s[i]++;ch.a[i]|=1u<<(q-1);}result=classify(ch);if(!result)bd.push_back(canon(ch.a,q));}cth[result]++;bcand++;}continue;}
     for(int r=mindeg;r<=D&&cost+r/2<D;r++)for(int m:masks[r]){if((m&~(m<<1)&eq)!=0)continue;Rows b=a;for(int i=0;i<D;i++)if(m>>i&1)b[i]|=1u<<(q-1);Profile ch(b);assert(ch.P==cost+r/2&&ch.q==q);int result=classify(ch);cth[result]++;bcand++;bool ex=q<Q&&ch.P+r/2<D;Key k=0;if(ex||!result)k=canon(b,q);if(ex){out.push_back(k);bextend++;}if(!result)bd.push_back(k);}
     if(out.size()>4000000 && (z%1024==0))uniq(out);if(bd.size()>1000000 && (z%1024==0))uniq(bd);
   }
#pragma omp parallel for schedule(static)
   for(int i=0;i<threads;i++){uniq(parts[i]);uniq(bad[i]);}
   for(int i=0;i<threads;i++){if(!parts[i].empty()){string path=workdir()+"/run-q"+to_string(q)+"-"+to_string(runs.size())+".bin";save(parts[i],path);runs.push_back(path);}badall.insert(badall.end(),bad[i].begin(),bad[i].end());for(int j=0;j<5;j++)ct[j]+=cts[i][j];}
   uniq(badall);cand+=bcand;extend+=bextend;processed+=n;
   if(processed==parentcount||processed%(batch*10)==0)cerr<<"progress q="<<q<<" parents="<<processed<<"/"<<parentcount<<" candidates="<<cand<<" bad="<<badall.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
   }
   uint64_t nextcount=merge_runs(runs,parentpath(q));save(badall,badpath(q));assert(accumulate(ct,ct+5,uint64_t(0))==cand);
   cerr<<"q="<<q<<" candidates="<<cand<<" extendible-candidates="<<extend<<" canonical-parents="<<nextcount<<" onefull="<<ct[1]<<" occupancy="<<ct[2]<<" cactus="<<ct[3]<<" blocks="<<ct[4]<<" bad-generated="<<ct[0]<<" bad-canonical="<<badall.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 if(end==Q){vector<Key>all;for(int q=0;q<=Q;q++){auto v=load(badpath(q));all.insert(all.end(),v.begin(),v.end());}uniq(all);save(all,workdir()+"/bad.bin");cerr<<"total distinct unresolved profiles="<<all.size()<<"\n";}
 return 0;
}
