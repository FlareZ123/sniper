#include "analytic10.hpp"
using Parent=uint64_t;
void uniqparent(vector<Parent>&x){sort(x.begin(),x.end());x.erase(unique(x.begin(),x.end()),x.end());}
void saveparent(const vector<Parent>&v,int q){ofstream f(workdir()+"/parents-q"+to_string(q)+".bin",ios::binary);uint64_t n=v.size();f.write((char*)&n,8);f.write((char*)v.data(),8*n);assert(f.good());}
vector<Parent> loadparent(int q){ifstream f(workdir()+"/parents-q"+to_string(q)+".bin",ios::binary);assert(f);uint64_t n;f.read((char*)&n,8);vector<Parent>v(n);f.read((char*)v.data(),8*n);assert(f.good());return v;}
void savebad(const vector<Key>&v,int q){ofstream f(workdir()+"/bad-q"+to_string(q)+".bin",ios::binary);uint64_t n=v.size();f.write((char*)&n,8);f.write((char*)v.data(),sizeof(Key)*n);assert(f.good());}
vector<Key> loadbad(int q){ifstream f(workdir()+"/bad-q"+to_string(q)+".bin",ios::binary);assert(f);uint64_t n;f.read((char*)&n,8);vector<Key>v(n);f.read((char*)v.data(),sizeof(Key)*n);assert(f.good());return v;}
int main(int argc,char**argv){init_choose();init_absent();int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):Q;assert(start>=0&&start<=end&&end<=Q);vector<Parent>prev;if(start==0){prev={0};saveparent(prev,0);assert(classify(Profile(Rows{}))==2);savebad({},0);}else prev=loadparent(start);
 vector<int> masks[D+1];for(int m=1;m<(1<<D);m++){int n=__builtin_popcount(m);if(n>=2)masks[n].push_back(m);}
 for(int q=start+1;q<=end;q++){
   auto begin=chrono::steady_clock::now();int threads=omp_get_max_threads();vector<vector<Parent>>parts(threads);vector<vector<Key>>bad(threads);vector<array<uint64_t,5>>cts(threads);uint64_t cand=0,extend=0;
#pragma omp parallel for schedule(dynamic,128) reduction(+:cand,extend)
   for(size_t z=0;z<prev.size();z++){
     Rows a=unpack(prev[z]);Profile p(a);assert(p.q==q-1);int cost=p.P,mindeg=2;for(int j=0;j<p.q;j++)mindeg=max(mindeg,__builtin_popcount(p.c[j]));assert(cost+mindeg/2<D);int eq=0;for(int i=1;i<D;i++)if(a[i]==a[i-1])eq|=1<<i;
     int th=omp_get_thread_num();auto&out=parts[th];auto&bd=bad[th];auto&ct=cts[th];
     for(int r=mindeg;r<=D&&cost+r/2<D;r++)for(int m:masks[r]){if((m&~(m<<1)&eq)!=0)continue;Rows b=a;for(int i=0;i<D;i++)if(m>>i&1)b[i]|=1u<<(q-1);Profile ch(b);assert(ch.P==cost+r/2&&ch.q==q);int result=classify(ch);ct[result]++;cand++;bool ex=q<Q&&ch.P+r/2<D;Key k=0;if(ex||!result)k=canon(b,q);if(ex){assert(k<(Key(1)<<64));out.push_back(Parent(k));extend++;}if(!result)bd.push_back(k);}
     if(out.size()>8000000 && (z%1024==0))uniqparent(out);if(bd.size()>1000000 && (z%1024==0))uniq(bd);
   }
#pragma omp parallel for schedule(static)
   for(int i=0;i<threads;i++){uniqparent(parts[i]);uniq(bad[i]);}
   vector<Parent>next;size_t sum=0;for(auto&v:parts)sum+=v.size();next.reserve(sum);for(auto&v:parts){next.insert(next.end(),v.begin(),v.end());vector<Parent>().swap(v);}uniqparent(next);prev.swap(next);saveparent(prev,q);
   vector<Key>badq;for(auto&v:bad)badq.insert(badq.end(),v.begin(),v.end());uniq(badq);savebad(badq,q);uint64_t ct[5]{};for(auto&a:cts)for(int j=0;j<5;j++)ct[j]+=a[j];assert(accumulate(ct,ct+5,uint64_t(0))==cand);
   cerr<<"q="<<q<<" candidates="<<cand<<" extendible-candidates="<<extend<<" canonical-parents="<<prev.size()<<" onefull="<<ct[1]<<" occupancy="<<ct[2]<<" cactus="<<ct[3]<<" blocks="<<ct[4]<<" bad-generated="<<ct[0]<<" bad-canonical="<<badq.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 if(end==Q){vector<Key>all;for(int q=0;q<=Q;q++){auto v=loadbad(q);all.insert(all.end(),v.begin(),v.end());}uniq(all);ofstream f(workdir()+"/bad.bin",ios::binary);uint64_t n=all.size();f.write((char*)&n,8);f.write((char*)all.data(),sizeof(Key)*n);assert(f.good());cerr<<"total distinct unresolved profiles="<<n<<"\n";}
 return 0;
}
