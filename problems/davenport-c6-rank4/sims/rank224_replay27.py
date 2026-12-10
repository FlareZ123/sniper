#!/usr/bin/env python3
"""Independent two-plane-plus-basis exclusion by direct-sum pullback.
The rank334 checker is specialized by changing ONLY rank predicates and the
input driver; the exact T, projection, branching and full G1--G4 test are unchanged.
"""
import hashlib,pathlib,subprocess as sp,sys,tempfile
S=pathlib.Path(__file__).resolve().parent
with tempfile.TemporaryDirectory(prefix='rank224-') as tmp:
 W=pathlib.Path(tmp)
 def call(*args):return sp.check_output(list(map(str,args)),cwd=W,text=True)
 # Both generators have identical local-orbit logic, with local dimension 2.
 s=(S/'rank334_types27.py').read_text().replace('local_types(3)','local_types(2)').replace('p),3)','p),2)').replace('range(3),2','range(2),2').replace('np.zeros(6','np.zeros(3').replace('range(3),repeat=2','range(2),repeat=2').replace('np.zeros(48','np.zeros(24').replace('z[12*k:12*k+6]','z[6*k:6*k+3]').replace('z[12*(k^d)+6:12*(k^d)+12]','z[6*(k^d)+3:6*(k^d)+6]').replace('solve(R,[1]*24,48)','solve(R,[1]*24,24)')
 (W/'rank224_generated_types.py').write_text(s)
 # Imported local-row generator lives beside the original source.
 import os
 env=os.environ.copy();env['PYTHONPATH']=str(S)+os.pathsep+env.get('PYTHONPATH','')
 out=sp.check_output([sys.executable,str(W/'rank224_generated_types.py'),str(W/'types.txt')],cwd=W,text=True,env=env);print(out,end='')
 assert (W/'types.txt').read_text()=='1 0 0 1 2 4 3 3 1 0 0 1 2 4 3 3\n'
 s=(S/'rank334_branch27.cpp').read_text();assert s.count('if(r<3)return;')==1 and s.count('rank5(X,4)!=3||rank5(Z,4)!=3')==1
 s=s.replace('if(r<3)return;','if(r<2)return;').replace('rank5(X,4)!=3||rank5(Z,4)!=3','rank5(X,4)!=2||rank5(Z,4)!=2');s=s[:s.index('int main(')]+r'''int main(int argc,char**argv){assert(argc==2);int p=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)pi[i][j]=pi[j][i]=p++;p=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++){array<int,3>a={i,j,k};do{ti[a[0]][a[1]][a[2]]=p;}while(next_permutation(a.begin(),a.end()));p++;}
 ifstream in(argv[1]);assert(in);Count ct;int a;while(in>>a){Mat A(4,Vec(4)),C(4,Vec(4));A[0][0]=a;for(int i=0;i<4;i++)for(int j=0;j<2;j++)if(i||j)in>>A[i][j];for(int i=0;i<4;i++)for(int j=2;j<4;j++)in>>C[i][j];assert(in);auto s=first(A,C);cerr<<"rank "<<s.rank<<" consistent "<<s.ok<<endl;if(s.ok){run(A,C,s.rank,ct);}}
 cout<<"systems "<<ct.systems<<" assignments "<<ct.assignments<<" sym "<<ct.syms<<" linear "<<ct.linear<<" H "<<ct.H<<" unique "<<ct.unique<<" exact "<<ct.exact<<endl;}
'''
 (W/'branch.cpp').write_text(s);call('g++','-std=c++17','-O3',W/'branch.cpp','-o',W/'branch')
 out=call(W/'branch',W/'types.txt');print(out,end='');assert out.strip()=='systems 1 assignments 625 sym 385 linear 167 H 4919 unique 2800 exact 0'
 print('rank224 PASS')
