#!/usr/bin/env python3
"""Generate A67 stage-3 exact search with A80 signed affine conditions.
Usage: python signed_affine_shell80.py > /tmp/shell80.cpp
The executable accepts macrodata.txt, the final lift file, and last derivative n.
All signed rows are necessary equalities, with no numerical pruning.
"""
from pathlib import Path
import subprocess,sys
p=subprocess.check_output([sys.executable,str(Path(__file__).with_name('macro_shell_fast67.py')),'3'],text=True)
def replace(old,new):
    global p
    assert p.count(old)==1,old
    p=p.replace(old,new)
block=r'''
// Read signed_deriv80_n.bin: exact weighted rows in the same integer x lattice.
// Every final residue must occur in every file. Global sign is immaterial.
vector<vector<Row>> signedRows;
vector<vector<unsigned>> signedIndex;
uint64_t signedPrunes=0;
void load_signed(int last){
 assert(4<=last&&last<=10&&sizeof(long)==8);
 for(int n=4;n<=last;n++){
  ifstream f("signed_deriv80_"+to_string(n)+".bin",ios::binary);assert(f);
  U nc,nr;f.read((char*)&nc,4);f.read((char*)&nr,4);
  vector<Row> rr;rr.reserve(nr);
  for(U i=0;i<nr;i++){array<long,33>a{};f.read((char*)a.data(),33*8);Row z{a[32],0,0,{}};for(int j=0;j<N;j++)if(a[j])z.r.emplace_back(j,a[j]);rr.push_back(move(z));}
  vector<unsigned> ix(C.size());size_t k=0;
  U prev=0;
  for(U i=0;i<nc;i++){U r,j;f.read((char*)&r,4);f.read((char*)&j,4);assert(f&&j<nr&&(!i||r>prev));prev=r;if(k<C.size()&&C[k].r==r){ix[k]=j;k++;}}
  assert(k==C.size()&&f.peek()==EOF);
  signedRows.push_back(move(rr));signedIndex.push_back(move(ix));
 }
}
// Exact interval proposal before expensive lattice and state construction.
bool signed_range(const State&s,int k){
 for(size_t n=0;n<signedRows.size();n++){const auto&r=signedRows[n][signedIndex[n][k]];
  if(r.r.empty()){if(r.off)return false;continue;}
  Z m=r.off*s.d+dot(r,s.b);
  if(m*m>s.c*var(s,r))return false;
 }
 return true;
}
bool signed_slice(State&s,Lattice&l,int k){
 for(size_t n=0;n<signedRows.size();n++){const auto&r=signedRows[n][signedIndex[n][k]];
  if(r.r.empty()){if(r.off)return false;continue;}
  Lattice next;if(!condlat(l,r,0,next))return false;
  State t;if(!cond(s,r,0,t))return false;
  l=move(next);s=move(t);
 }
 return true;
}
'''
replace('// Shared exact interval cuts',block+'\n// Shared exact interval cuts')
replace('loadc(argv[2]);ios::sync_with_stdio(false);','loadc(argv[2]);assert(argc==4);load_signed(stoi(argv[3]));ios::sync_with_stdio(false);')
replace('for(auto t:cand){int k=t.k;Lattice nl;if(!paritylat(lt,C[k].r,t.b,nl))continue;cosets++;if(!recur(st,nl,q))return false;}','for(auto t:cand){int k=t.k;if(!signed_range(st,k)){signedPrunes++;continue;}Lattice nl;if(!paritylat(lt,C[k].r,t.b,nl))continue;State ss=st;if(!signed_slice(ss,nl,k)){signedPrunes++;continue;}cosets++;if(!recur(ss,nl,q))return false;}')
replace('<<" total leaves "<<leaves<<" sec "','<<" signed prunes cumulative "<<signedPrunes<<" total leaves "<<leaves<<" sec "')
sys.stdout.write(p)
